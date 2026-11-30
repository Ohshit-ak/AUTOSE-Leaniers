"""Re-verify the stored results of the chain path from scratch (no model, Lean only).

A chain run records, for every spec, `full_check` = "Lean accepted the whole file ending in
`theorem system_ok`". That flag is written once, at the end of the run. This tool checks it again,
independently, so that the headline "verified end to end" can be reproduced by anyone and so that
a change to the framework (new proof scripts, a new Lean version) or a damaged / edited file is
noticed.

For each spec whose file claims `system_ok` it checks, in this order:

    loopholes   no `sorry` / `admit` / `native_decide` / `axiom` in the code (comments ignored);
                exactly one `def Spec` and one `theorem system_ok`
    right spec  the L0 section of the file is the spec in the L0 run's `specs.json`
    right claim the final claim is the one the harness writes (`chain_pipeline.system_theorem`);
                the PO3 statement of every contract and the PO1 / PO2 statements have the harness's form
    Lean        the file is compiled again with `#print axioms system_ok` appended; only Lean's three
                standard axioms are allowed (no `sorryAx`, no user axiom)

and compares the outcome with the stored `full_check`:

    confirmed         stored true, still verified
    regression        stored true, NOT verified now (the reasons are listed)
    unexpected-pass   stored false / missing, verified now
    still-failing     stored false, not verified now
    not-claimed       the file has no `system_ok` (L1 or L2 failed): nothing to re-verify
    missing-file      the record has a claim but the Lean file is not there

Usage (from harness/):
    python reverify.py "../runs/2009 - video search/qwen-chain-v5"          # all rep* folders
    python reverify.py "../runs/2009 - video search/qwen-chain-v5/rep1" --jobs 4
    python reverify.py RUN … --only REQ-2 REQ-3 --out /some/folder
    python reverify.py RUN --l0-run "../runs/<doc>/qwen-v11/rep1"           # when chain_meta.json has none

Output (default `<run folder>/reverify/`): `reverify.json` (one record per spec, totals, and the setup:
Lean version, a fingerprint of the framework files, the git commit) and `reverify.md`.
Exit status: 0 = every stored result re-verified, 1 = a regression / guard failure on a stored
result, 2 = the run could not be read.

The files compared are the ones `chain_pipeline.lean_file` writes (`<rep>/l1l2/<id>.lean`); the older
shard files (`l1l2.<a>-<b>.json`) are not read.
"""
import argparse
import concurrent.futures
import hashlib
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path
from typing import Dict, List, Optional

import chain_checks as C
import po
from chain_pipeline import system_theorem
from config import FRAMEWORK_PATH, ROOT
from lean_runner import check_lean

# What Lean itself needs for `decide`, `omega`, `simp` and classical reasoning. Anything else
# (`sorryAx`, an axiom the code declared) is not a proof.
STANDARD_AXIOMS = frozenset({"propext", "Classical.choice", "Quot.sound"})

STATUSES = ("confirmed", "regression", "unexpected-pass", "still-failing", "not-claimed", "missing-file")

_AX_NONE = re.compile(r"'?system_ok'?\s+does not depend on any axioms")
_AX_LIST = re.compile(r"'?system_ok'?\s+depends on axioms:\s*\[(.*?)\]", re.DOTALL)
_L0_MARK = re.compile(r"^-- L0 spec[ \t]*$", re.MULTILINE)
_L1_MARK = re.compile(r"^-- L1 architecture \(.*$", re.MULTILINE)
_E2E_MARK = re.compile(r"^-- end to end \(.*$", re.MULTILINE)


# ---------------------------------------------------------------------------
# Pure functions (no Lean): easy to test
# ---------------------------------------------------------------------------

def norm(text: str) -> str:
    """Whitespace-insensitive form, for comparing Lean text."""
    return " ".join(text.split())


def parse_axioms(output: str) -> Optional[List[str]]:
    """Axioms `#print axioms system_ok` reported: [] for none, None if the message is not there."""
    if _AX_NONE.search(output):
        return []
    m = _AX_LIST.search(output)
    if not m:
        return None
    return [a.strip() for a in m.group(1).replace("\n", " ").split(",") if a.strip()]


def split_sections(text: str) -> Dict[str, str]:
    """{'l0': the spec, 'e2e': the final claim} cut at the comment markers `lean_file` writes.
    A missing marker gives an empty string for that part."""
    out = {"l0": "", "e2e": ""}
    m0 = _L0_MARK.search(text)
    if m0:
        m1 = _L1_MARK.search(text, m0.end())
        end = m1.start() if m1 else len(text)
        out["l0"] = text[m0.end():end].strip()
    me = _E2E_MARK.search(text)
    if me:
        out["e2e"] = text[me.end():].strip()
    return out


def claims_system_ok(text: str) -> bool:
    """True when the file states `theorem system_ok` (outside comments)."""
    return bool(re.search(r"^theorem\s+system_ok\b", C.strip_comments(text), re.MULTILINE))


def static_problems(text: str, spec_text: Optional[str], contracts: List[str]) -> List[str]:
    """Everything that can be checked without running Lean. Empty list = nothing wrong."""
    problems: List[str] = []
    code = C.strip_comments(text)
    for w in po.forbidden_words(code):
        problems.append(f"loophole: `{w}` is in the file")
    n_spec = len(re.findall(r"^def\s+Spec\b", code, re.MULTILINE))
    if n_spec != 1:
        problems.append(f"`def Spec` appears {n_spec} times (it must be exactly once)")
    n_ok = len(re.findall(r"^theorem\s+system_ok\b", code, re.MULTILINE))
    if n_ok != 1:
        problems.append(f"`theorem system_ok` appears {n_ok} times (it must be exactly once)")

    sections = split_sections(text)
    if spec_text is None:
        problems.append("the L0 spec for this id was not found in the L0 run's specs.json")
    elif norm(sections["l0"]) != norm(spec_text):
        problems.append("the L0 spec in the file differs from the spec in specs.json")

    if len(contracts) not in (1, 2):
        problems.append(f"expected 1 or 2 contracts, the record has {len(contracts)}")
        return problems
    expected = norm(system_theorem(contracts))
    if norm(sections["e2e"]) != expected:
        problems.append("the final claim is not the one the harness writes for these contracts")
    flat = norm(code)
    for c in contracts:
        stmt = norm(po.po3_statement(c, f"{c}Impl", f"{c}Impl_ok")) + " :="
        if stmt not in flat:
            problems.append(f"the PO3 statement for `{c}` is missing or changed ({stmt[:-3]})")
    if len(contracts) == 2:
        stmt = norm(po.po1_statement(contracts[0], contracts[1])) + " :="
        if stmt not in flat:
            problems.append(f"the PO1 statement is missing or changed ({stmt[:-3]})")
    if not re.search(r"theorem po2 : Contract\.Refines .+? Spec :=", flat):
        problems.append("the PO2 statement is missing or changed (`theorem po2 : Contract.Refines … Spec`)")
    return problems


def axiom_problems(axioms: Optional[List[str]]) -> List[str]:
    if axioms is None:
        return ["could not read the axioms of `system_ok` from Lean's output"]
    extra = [a for a in axioms if a not in STANDARD_AXIOMS]
    return [f"`system_ok` depends on a non-standard axiom: {', '.join(extra)}"] if extra else []


def classify(stored: Optional[bool], claimed: bool, ok: bool) -> str:
    """The status of one spec (see the module docstring)."""
    if not claimed:
        return "not-claimed"
    if stored is True:
        return "confirmed" if ok else "regression"
    return "unexpected-pass" if ok else "still-failing"


# ---------------------------------------------------------------------------
# One spec
# ---------------------------------------------------------------------------

def lean_recheck(text: str) -> dict:
    """Compile `text` with `#print axioms system_ok` appended (one Lean run)."""
    r = check_lean(text.rstrip() + "\n\n#print axioms system_ok\n")
    if not r["success"]:
        return {"compiles": False, "axioms": None, "error": (r.get("error") or "")[:1500]}
    return {"compiles": True, "axioms": parse_axioms(r.get("output") or ""), "error": ""}


def reverify_entry(task: dict) -> dict:
    """Re-verify one spec. `task` has only plain data so it can go to a worker process:
    id, stored (full_check or None), contracts, spec_text, path (or None), text (or None)."""
    t0 = time.time()
    rec = {"id": task["id"], "stored": task["stored"], "problems": [], "axioms": None, "compiles": None}
    text = task["text"]
    if not task["claimed_in_record"]:
        rec.update(status="not-claimed")
    elif text is None:
        rec.update(status="missing-file", problems=[f"the Lean file is missing: {task['path']}"])
    elif not claims_system_ok(text):
        rec.update(status=classify(task["stored"], False, False))
    else:
        problems = static_problems(text, task["spec_text"], task["contracts"])
        check = lean_recheck(text)
        rec["compiles"] = check["compiles"]
        rec["axioms"] = check["axioms"]
        if not check["compiles"]:
            problems.append("Lean rejects the file: " + (check["error"].strip().splitlines() or ["(no message)"])[0][:200])
        else:
            problems += axiom_problems(check["axioms"])
        rec["problems"] = problems
        rec["status"] = classify(task["stored"], True, not problems)
    rec["seconds"] = round(time.time() - t0, 1)
    return rec


# ---------------------------------------------------------------------------
# A run folder
# ---------------------------------------------------------------------------

def rel(path: Path) -> str:
    """`path` relative to the repo root when it is inside it (reports stay portable)."""
    try:
        return str(Path(path).resolve().relative_to(ROOT))
    except ValueError:
        return str(path)


def lean_file_name(spec_id: str) -> str:
    """The file name `chain_pipeline.run` gives to a spec's Lean file."""
    return re.sub(r"[^\w.-]", "_", spec_id) + ".lean"


def find_reps(path: Path) -> List[Path]:
    """`path` is a rep folder (has l1l2.json) or a run folder with rep*/ inside."""
    if (path / "l1l2.json").exists():
        return [path]
    return sorted(p.parent for p in path.glob("rep*/l1l2.json"))


def resolve_l0_run(rep: Path, override: Optional[str]) -> Optional[Path]:
    """The L0 run folder (with specs.json) this repetition read."""
    name = override
    meta = rep / "chain_meta.json"
    if not name and meta.exists():
        name = json.loads(meta.read_text(encoding="utf-8")).get("l0_run")
    if not name:
        return None
    p = Path(name)
    return p if p.is_absolute() else (ROOT / p if (ROOT / p).exists() else (Path.cwd() / p))


def load_specs(l0_run: Path) -> Dict[str, str]:
    data = json.loads((l0_run / "specs.json").read_text(encoding="utf-8"))
    return {r["id"]: r.get("lean_predicate") for r in data["results"]}


def build_tasks(rep: Path, specs: Dict[str, str], only: Optional[List[str]]) -> List[dict]:
    records = json.loads((rep / "l1l2.json").read_text(encoding="utf-8"))
    tasks = []
    for e in records:
        if only and e["id"] not in only:
            continue
        l1 = e.get("l1") or {}
        path = rep / "l1l2" / lean_file_name(e["id"])
        tasks.append({
            "id": e["id"],
            "stored": e.get("full_check"),
            "contracts": list(l1.get("contracts") or []),
            "spec_text": specs.get(e["id"]),
            "claimed_in_record": bool(e.get("system_theorem")),
            "path": str(path),
            "text": path.read_text(encoding="utf-8") if path.exists() else None,
        })
    return tasks


def environment() -> dict:
    """Lean version, a fingerprint of the framework, and the git commit of this checkout."""
    env = {"lean": "unknown", "framework_sha": "unknown", "git_commit": "unknown", "git_dirty": None}
    try:
        r = subprocess.run(["lake", "env", "lean", "--version"], cwd=FRAMEWORK_PATH, capture_output=True,
                           text=True, timeout=120)
        env["lean"] = (r.stdout or r.stderr).strip().splitlines()[0]
    except Exception:
        pass
    try:
        h = hashlib.sha256()
        files = sorted((FRAMEWORK_PATH / "ContractForge").glob("*.lean")) + [FRAMEWORK_PATH / "lean-toolchain"]
        for f in files:
            if f.exists():
                h.update(f.name.encode() + b"\0" + f.read_bytes() + b"\0")
        env["framework_sha"] = h.hexdigest()[:16]
    except Exception:
        pass
    try:
        env["git_commit"] = subprocess.run(["git", "rev-parse", "--short", "HEAD"], cwd=ROOT, capture_output=True,
                                           text=True, timeout=30).stdout.strip() or "unknown"
        dirty = subprocess.run(["git", "status", "--porcelain", "--", "framework", "harness"], cwd=ROOT,
                               capture_output=True, text=True, timeout=30).stdout.strip()
        env["git_dirty"] = bool(dirty)
    except Exception:
        pass
    return env


def totals(entries: List[dict]) -> dict:
    t = {s: 0 for s in STATUSES}
    for e in entries:
        t[e["status"]] += 1
    return t


def reverify_rep(rep: Path, l0_override: Optional[str], only: Optional[List[str]], jobs: int) -> dict:
    l0_run = resolve_l0_run(rep, l0_override)
    if l0_run is None or not (l0_run / "specs.json").exists():
        raise FileNotFoundError(f"no L0 specs.json for {rep} (looked at {l0_run}); pass --l0-run")
    meta_path = rep / "chain_meta.json"
    meta = json.loads(meta_path.read_text(encoding="utf-8")) if meta_path.exists() else {}
    tasks = build_tasks(rep, load_specs(l0_run), only)
    print(f"[reverify] {rep}: {len(tasks)} specs, L0 run {l0_run}", flush=True)
    entries: List[dict] = []
    todo = [t for t in tasks]
    if jobs > 1 and len(todo) > 1:
        with concurrent.futures.ProcessPoolExecutor(max_workers=jobs) as pool:
            for k, rec in enumerate(pool.map(reverify_entry, todo), 1):
                entries.append(rec)
                print(f"[reverify {k}/{len(todo)}] {rec['id']}: {rec['status']}  {rec['seconds']}s", flush=True)
    else:
        for k, t in enumerate(todo, 1):
            rec = reverify_entry(t)
            entries.append(rec)
            print(f"[reverify {k}/{len(todo)}] {rec['id']}: {rec['status']}  {rec['seconds']}s", flush=True)
    return {"rep_dir": rel(rep), "l0_run": rel(l0_run), "stored_run_commit": meta.get("git_commit"),
            "harness_version": meta.get("harness_version"), "totals": totals(entries), "entries": entries}


# ---------------------------------------------------------------------------
# Reports
# ---------------------------------------------------------------------------

def is_failure(entry: dict) -> bool:
    """What makes the exit status 1: a stored result that does not hold, or a missing file."""
    return entry["status"] in ("regression", "missing-file")


def markdown(report: dict) -> str:
    env = report["environment"]
    lines = ["# Re-verification report", "",
             "| setup | value |", "|---|---|",
             f"| Lean | {env['lean']} |", f"| framework fingerprint | `{env['framework_sha']}` |",
             f"| git commit of this checkout | `{env['git_commit']}`{' (uncommitted changes in framework/harness)' if env['git_dirty'] else ''} |",
             f"| date | {report['date']} |", ""]
    for run in report["runs"]:
        t = run["totals"]
        claimed = t["confirmed"] + t["regression"] + t["unexpected-pass"] + t["still-failing"]
        lines += [f"## {run['rep_dir']}", "",
                  f"L0 run: `{run['l0_run']}` · stored run commit: `{run['stored_run_commit']}` · "
                  f"harness: `{run['harness_version']}`", "",
                  "| status | specs |", "|---|---|"]
        lines += [f"| {s} | {t[s]} |" for s in STATUSES]
        lines += ["", f"Of {claimed} specs with a `system_ok` claim, **{t['confirmed']}** are confirmed and "
                      f"**{t['regression']}** are regressions.", ""]
        bad = [e for e in run["entries"] if e["status"] in ("regression", "unexpected-pass", "missing-file")]
        if bad:
            lines += ["| spec | status | reasons |", "|---|---|---|"]
            for e in bad:
                lines.append(f"| {e['id']} | {e['status']} | {'; '.join(e['problems'])[:300] or '-'} |")
            lines.append("")
    return "\n".join(lines) + "\n"


def write_reports(out_dir: Path, report: dict) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "reverify.json").write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    (out_dir / "reverify.md").write_text(markdown(report), encoding="utf-8")


def main(argv: Optional[List[str]] = None) -> int:
    ap = argparse.ArgumentParser(description="Re-verify stored chain-path results (Lean only, no model).")
    ap.add_argument("run", nargs="+", help="a run folder (with rep*/) or a rep folder (with l1l2.json)")
    ap.add_argument("--l0-run", help="L0 run folder with specs.json (default: `l0_run` in chain_meta.json)")
    ap.add_argument("--only", nargs="+", metavar="ID", help="only these spec ids")
    ap.add_argument("--jobs", type=int, default=min(8, os.cpu_count() or 1), help="Lean runs in parallel")
    ap.add_argument("--out", help="output folder (default: <run folder>/reverify)")
    args = ap.parse_args(argv)

    run_dirs = [Path(r).resolve() for r in args.run]
    reps_by_run = {}
    for rd in run_dirs:
        reps = find_reps(rd)
        if not reps:   # e.g. an SRS whose specs never reached L1: warn, keep going
            print(f"[reverify] skipped: no l1l2.json under {rd}", file=sys.stderr)
            continue
        reps_by_run[rd] = reps
    if not reps_by_run:
        print("[reverify] nothing to re-verify", file=sys.stderr)
        return 2

    env = environment()
    print(f"[reverify] {env['lean']}, framework {env['framework_sha']}, git {env['git_commit']}"
          f"{' (dirty)' if env['git_dirty'] else ''}", flush=True)
    status = 0
    for rd, reps in reps_by_run.items():
        runs = []
        for rep in reps:
            try:
                runs.append(reverify_rep(rep, args.l0_run, args.only, max(1, args.jobs)))
            except FileNotFoundError as ex:
                print(f"[reverify] {ex}", file=sys.stderr)
                return 2
        report = {"environment": env, "date": time.strftime("%Y-%m-%d %H:%M:%S"), "runs": runs}
        out_dir = Path(args.out).resolve() if args.out else rd / "reverify"
        write_reports(out_dir, report)
        for run in runs:
            t = run["totals"]
            print(f"[reverify] {run['rep_dir']}: " + ", ".join(f"{s}={t[s]}" for s in STATUSES if t[s]), flush=True)
            if any(is_failure(e) for e in run["entries"]):
                status = 1
        print(f"[reverify] report -> {out_dir}", flush=True)
    return status


if __name__ == "__main__":
    sys.exit(main())
