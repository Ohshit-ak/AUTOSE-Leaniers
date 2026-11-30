#!/usr/bin/env python3
"""Headline numbers for the latest runs only: L0 v11, chain-v5 strict and fallback, and the
re-verification after the PO3 merge. Stored runs only: no model, no Lean, no GPU.

    python evaluation/metrics.py [--runs runs] [--out-dir docs/analysis]

Inputs (older runs such as chain-v3/v4, the L0 v1–v10.1 history, the v10.1 ablation, the graph path
and the CEX experiment are deliberately left out):

    runs/<doc>/qwen-v11/rep1/{specs,review}.json          L0 v11. ONE run per project: no spread, so no
                                                          L0 difference can be called real
    runs/<doc>/qwen-chain-v5/rep*/l1l2.json               chain-v5 strict, 3 seeds
    runs/<doc>/qwen-chain-v5-fallback/rep*/l1l2.json      chain-v5 with --fallback-single, 3 seeds
    runs/<doc>/<setting>/reverify-after-po3/reverify.json `harness/reverify.py` after merging PR #3

Counting is done by `summarize_e2e.metrics` / `failures` and `funnel.doc_row`, so the numbers are the
published ones ("verified end to end" = `full_check` true in `l1l2.json`).

Sections of the report (docs/analysis/metrics.md, metrics.json):
    1  L0 v11                       entries, compile, L0.5 pass / flag / fail (a single run)
    2  Headline                     each seed's total over all projects, then mean (min–max) over the seeds
    3  Strict against fallback      a difference is REAL only if the seed ranges do not overlap; otherwise it
                                    is noise and is not claimed (the rule of evaluation/compare_runs.py).
                                    Per project, only the real ones are listed
    4  Failure classes              L1 / L2 classes of the failed specs, per seed
    5  Re-verification after PO3    stored "verified" against what `reverify.py` confirmed
"""
import argparse
import json
import statistics
import sys
from collections import Counter
from pathlib import Path
from typing import Dict, List, Optional

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(HERE))

import funnel  # noqa: E402
import summarize_e2e as S  # noqa: E402

L0_RUN = "qwen-v11"
SETTINGS = {"strict": "qwen-chain-v5", "fallback": "qwen-chain-v5-fallback"}
REVERIFY_DIR = "reverify-after-po3"

# (key in summarize_e2e.metrics, label in the report)
HEADLINE = [
    ("specs", "L0 specs sent to L1 (passed L0.5)"),
    ("end to end", "verified end to end"),
    ("end to end, non-trivial spec", "verified, non-trivial spec"),
    ("end to end, non-trivial spec, model wrote code", "verified, non-trivial, model wrote code"),
    ("weak specs (satisfied by copies and constants)", "weak specs (a copy-and-constant program satisfies them)"),
    ("L1 chain (two components)", "real two-component splits accepted by L1"),
    ("end to end, chain", "verified end to end, two components"),
]


# ---------------------------------------------------------------------------
# Loading
# ---------------------------------------------------------------------------

def project_dirs(runs: Path) -> List[Path]:
    """Projects that have an L0 v11 run."""
    return sorted(p for p in runs.iterdir() if p.is_dir() and (p / L0_RUN / "rep1" / "specs.json").exists())


def load_setting(doc: Path, run_name: str) -> List[list]:
    """The records of every repetition, or [] when the project has no such run (nothing reached L1)."""
    run = doc / run_name
    if not run.exists():
        return []
    try:
        return [d for _, d in S.load_run(run)]
    except SystemExit:      # summarize_e2e exits when a folder has no l1l2.json
        return []


def reverify_of(doc: Path, run_name: str) -> Optional[dict]:
    p = doc / run_name / REVERIFY_DIR / "reverify.json"
    if not p.exists():
        return None
    data = json.loads(p.read_text(encoding="utf-8"))
    totals: Counter = Counter()
    for run in data["runs"]:
        totals.update(run["totals"])
    env = data["environment"]
    return {"totals": dict(totals), "reps": len(data["runs"]), "framework_sha": env.get("framework_sha"),
            "git_commit": env.get("git_commit"), "date": data.get("date")}


# ---------------------------------------------------------------------------
# Numbers
# ---------------------------------------------------------------------------

def seed_totals(per_project: Dict[str, List[dict]], key: str) -> List[float]:
    """[the sum over projects of `key` for seed 1, for seed 2, …]"""
    n = max((len(v) for v in per_project.values()), default=0)
    return [sum(v[k].get(key, 0) for v in per_project.values() if k < len(v)) for k in range(n)]


def compare(a: List[float], b: List[float]) -> dict:
    """strict (a) against fallback (b). REAL only if the seed ranges do not overlap."""
    diff = (statistics.mean(b) - statistics.mean(a)) if a and b else 0.0
    if len(a) < 2 or len(b) < 2:
        return {"verdict": "cannot judge", "diff": diff}
    if max(a) < min(b) or max(b) < min(a):
        return {"verdict": "real", "diff": diff}
    return {"verdict": "noise", "diff": diff}


def stat(values: List[float]) -> dict:
    return {"mean": statistics.mean(values), "min": min(values), "max": max(values), "values": list(values)} \
        if values else {"mean": 0.0, "min": 0.0, "max": 0.0, "values": []}


def fmt(values: List[float]) -> str:
    return S.spread(list(values)) if values else "-"


def fmt_pct(nums: List[float], dens: List[float]) -> str:
    rates = [100.0 * n / d for n, d in zip(nums, dens) if d]
    return (f"{statistics.mean(rates):.1f} % ({min(rates):.1f}–{max(rates):.1f})") if rates else "-"


def failure_totals(per_project_failures: Dict[str, List[dict]], level: str) -> Dict[str, List[float]]:
    """{class: [total over projects for seed 1, seed 2, …]} for level 'l1' or 'l2'."""
    n = max((len(v) for v in per_project_failures.values()), default=0)
    classes = sorted({c for v in per_project_failures.values() for f in v for c in f[level]})
    return {c: [sum(v[k][level].get(c, 0) for v in per_project_failures.values() if k < len(v)) for k in range(n)]
            for c in classes}


# ---------------------------------------------------------------------------
# The report
# ---------------------------------------------------------------------------

def build(runs: Path) -> dict:
    docs = project_dirs(runs)
    rep: dict = {"projects_with_L0": [d.name for d in docs]}

    # 1. L0 v11 (a single run per project)
    l0_rows = {d.name: funnel.doc_row(d) for d in docs}
    keys = ("entries", "compile", "rejects bad example", "L0.5 pass", "L0.5 flag", "L0.5 fail")
    rep["l0"] = {"rows": {n: {k: r[k] for k in keys} for n, r in l0_rows.items()},
                 "totals": {k: sum(r[k] for r in l0_rows.values()) for k in keys}}

    # 2.-4. the chain runs
    per: Dict[str, Dict[str, List[dict]]] = {}      # setting -> project -> [metrics per seed]
    fails: Dict[str, Dict[str, List[dict]]] = {}
    stored_true: Dict[str, int] = {}
    for setting, run_name in SETTINGS.items():
        per[setting], fails[setting] = {}, {}
        stored_true[setting] = 0
        for d in docs:
            reps = load_setting(d, run_name)
            if not reps:
                continue
            per[setting][d.name] = [S.metrics(r, {}) for r in reps]
            fails[setting][d.name] = [S.failures(r) for r in reps]
            stored_true[setting] += sum(1 for r in reps for e in r if e.get("full_check") is True)
    rep["projects_with_chain"] = sorted(per["strict"])

    head = {}
    for setting in SETTINGS:
        head[setting] = {key: seed_totals(per[setting], key) for key, _ in HEADLINE}
    rep["headline"] = {s: {k: stat(v) for k, v in h.items()} for s, h in head.items()}
    rep["headline_compare"] = {key: compare(head["strict"][key], head["fallback"][key]) for key, _ in HEADLINE}
    rep["seeds"] = {s: len(head[s]["specs"]) for s in SETTINGS}

    # 3. per project, strict against fallback
    rows = {}
    for name in sorted(per["strict"]):
        a = [m.get("end to end", 0) for m in per["strict"][name]]
        b = [m.get("end to end", 0) for m in per["fallback"].get(name, [])]
        n_specs = [m.get("specs", 0) for m in per["fallback"].get(name, per["strict"][name])]
        rows[name] = {"specs": stat(n_specs), "strict": stat(a), "fallback": stat(b), **compare(a, b)}
    rep["per_project"] = rows

    # 4. failure classes
    rep["failures"] = {s: {lvl: {c: stat(v) for c, v in failure_totals(fails[s], lvl).items()}
                           for lvl in ("l1", "l2")} for s in SETTINGS}
    fc = {}
    for lvl in ("l1", "l2"):
        fs, ff = failure_totals(fails["strict"], lvl), failure_totals(fails["fallback"], lvl)
        zs, zf = [0] * rep["seeds"]["strict"], [0] * rep["seeds"]["fallback"]    # a class absent from a setting = 0
        fc[lvl] = {c: compare(fs.get(c, zs), ff.get(c, zf)) for c in sorted(set(fs) | set(ff))}
    rep["failure_compare"] = fc

    # 5. re-verification after PO3
    rv = {}
    for setting, run_name in SETTINGS.items():
        found = {d.name: reverify_of(d, run_name) for d in docs if d.name in per[setting]}
        got = {n: r for n, r in found.items() if r}
        totals: Counter = Counter()
        for r in got.values():
            totals.update(r["totals"])
        rv[setting] = {
            "projects_with_chain_runs": len(per[setting]), "projects_with_report": len(got),
            "stored_verified": stored_true[setting], "confirmed": totals.get("confirmed", 0),
            "regression": totals.get("regression", 0), "unexpected_pass": totals.get("unexpected-pass", 0),
            "still_failing": totals.get("still-failing", 0), "not_claimed": totals.get("not-claimed", 0),
            "missing_file": totals.get("missing-file", 0),
            "framework_sha": sorted({r["framework_sha"] for r in got.values()}),
            "git_commit": sorted({r["git_commit"] for r in got.values()}),
            "complete": len(got) == len(per[setting]) and len(per[setting]) > 0,
            "all_stored_confirmed": bool(got) and totals.get("confirmed", 0) == stored_true[setting]
            and totals.get("regression", 0) == 0 and totals.get("missing-file", 0) == 0,
        }
    rep["reverify"] = rv
    return rep


def render(rep: dict) -> str:
    L: List[str] = ["# Metrics: latest runs only", "",
                    "Inputs: **L0 v11** (one run per project), **chain-v5 strict** and **chain-v5 fallback** (3 seeds each), "
                    "and the **re-verification after the PO3 merge**. Older runs are not shown. "
                    "Generated by `evaluation/metrics.py` from the stored runs; nothing here is typed by hand.", "",
                    "A difference between two settings is called **real** only if the seed ranges do not overlap "
                    "(three seeds do not support a formal significance test); otherwise it is noise and is not claimed.", ""]
    t = rep["l0"]["totals"]
    L += ["## 1. L0 v11", "",
          "A single run per project, so there is no spread and no difference to another run can be called real.", "",
          "| stage | entries | share of all entries |", "|---|---|---|",
          f"| parsed L0 entries | {t['entries']} | 100 % |",
          f"| compile | {t['compile']} | {100 * t['compile'] / max(t['entries'], 1):.0f} % |",
          f"| pass L0.5 (these go to L1) | {t['L0.5 pass']} | {100 * t['L0.5 pass'] / max(t['entries'], 1):.0f} % |",
          f"| flagged | {t['L0.5 flag']} | {100 * t['L0.5 flag'] / max(t['entries'], 1):.0f} % |",
          f"| failed | {t['L0.5 fail']} | {100 * t['L0.5 fail'] / max(t['entries'], 1):.0f} % |", ""]

    seeds = rep["seeds"]
    L += ["## 2. Headline", "",
          f"Each seed's total over {len(rep['projects_with_chain'])} projects, then the mean (min–max) over the seeds "
          f"(strict: {seeds['strict']} seeds, fallback: {seeds['fallback']} seeds).", "",
          "| measure | strict | fallback | strict against fallback |", "|---|---|---|---|"]
    h = rep["headline"]
    for key, label in HEADLINE:
        a, b = h["strict"][key]["values"], h["fallback"][key]["values"]
        c = rep["headline_compare"][key]
        verdict = (f"**real**: fallback {'higher' if c['diff'] > 0 else 'lower'} by {abs(c['diff']):.1f}"
                   if c["verdict"] == "real" else c["verdict"])
        L.append(f"| {label} | {fmt(a)} | {fmt(b)} | {verdict} |")
    sa, fa = h["strict"], h["fallback"]
    L.append(f"| rate: verified / specs | {fmt_pct(sa['end to end']['values'], sa['specs']['values'])} | "
             f"{fmt_pct(fa['end to end']['values'], fa['specs']['values'])} | |")
    L.append(f"| rate: non-trivial / specs | {fmt_pct(sa['end to end, non-trivial spec']['values'], sa['specs']['values'])} | "
             f"{fmt_pct(fa['end to end, non-trivial spec']['values'], fa['specs']['values'])} | |")
    L.append("")

    real = {n: r for n, r in rep["per_project"].items() if r["verdict"] == "real"}
    noise = [n for n, r in rep["per_project"].items() if r["verdict"] == "noise"]
    L += ["## 3. Strict against fallback, per project", "",
          f"Only real differences are listed. {len(real)} of {len(rep['per_project'])} projects differ beyond the seed "
          f"spread; the other {len(noise)} are noise" +
          (f" ({'; '.join(n for n, r in rep['per_project'].items() if r['verdict'] == 'cannot judge')} cannot be judged)."
           if any(r["verdict"] == "cannot judge" for r in rep["per_project"].values()) else "."), ""]
    if real:
        L += ["| project | specs | strict | fallback | difference |", "|---|---|---|---|---|"]
        for n, r in real.items():
            L.append(f"| {n} | {r['specs']['mean']:g} | {fmt(r['strict']['values'])} | {fmt(r['fallback']['values'])} | "
                     f"{r['diff']:+.2f} |")
    else:
        L.append("No project differs beyond the seed spread.")
    L.append("")

    L += ["## 4. Failure classes", "", "Failed specs by the class of their first failure, summed over projects per seed "
          "(mean (min–max)). A class is marked only when strict and fallback differ beyond the spread.", ""]
    for lvl, title in (("l1", "L1"), ("l2", "L2 (component level)")):
        classes = sorted(set(rep["failures"]["strict"][lvl]) | set(rep["failures"]["fallback"][lvl]),
                         key=lambda c: -rep["failures"]["fallback"][lvl].get(c, {"mean": 0})["mean"])
        L += [f"### {title}", ""]
        if lvl == "l1":
            L += ["A class ending in \"(fell back to single)\" is a split that failed and was retried as one component, "
                  "so that spec was not lost.", ""]
        if not classes:
            L += ["none", ""]
            continue
        L += ["| class | strict | fallback | strict against fallback |", "|---|---|---|---|"]
        for c in classes:
            a = rep["failures"]["strict"][lvl].get(c, {"values": [0] * seeds["strict"]})["values"]
            b = rep["failures"]["fallback"][lvl].get(c, {"values": [0] * seeds["fallback"]})["values"]
            cmp = rep["failure_compare"][lvl][c]
            mark = f"**real** ({cmp['diff']:+.1f})" if cmp["verdict"] == "real" else cmp["verdict"]
            L.append(f"| {c} | {fmt(a)} | {fmt(b)} | {mark} |")
        L.append("")

    L += ["## 5. Re-verification after the PO3 merge", "",
          "`harness/reverify.py` compiles every stored `system_ok` file again with the current framework. "
          "\"Confirmed\" means it still verifies.", "",
          "| | strict | fallback |", "|---|---|---|"]
    r = rep["reverify"]
    rows = [("projects with a chain run", "projects_with_chain_runs"), ("projects with a re-verification report", "projects_with_report"),
            ("stored as verified (all seeds)", "stored_verified"), ("confirmed (all seeds)", "confirmed"),
            ("regressions", "regression"), ("unexpected passes", "unexpected_pass"),
            ("still failing (stored false)", "still_failing"), ("not claimed (no `system_ok`)", "not_claimed"),
            ("missing files", "missing_file")]
    for label, key in rows:
        L.append(f"| {label} | {r['strict'][key]} | {r['fallback'][key]} |")
    L.append(f"| framework fingerprint | {', '.join(r['strict']['framework_sha']) or '-'} | {', '.join(r['fallback']['framework_sha']) or '-'} |")
    L.append(f"| git commit of the check | {', '.join(r['strict']['git_commit']) or '-'} | {', '.join(r['fallback']['git_commit']) or '-'} |")
    for s in ("strict", "fallback"):
        x = r[s]
        if not x["projects_with_report"]:
            L += ["", f"**{s}: not re-verified** (no report found)."]
        elif not x["complete"]:
            L += ["", f"**{s}: re-verification is incomplete** ({x['projects_with_report']} of {x['projects_with_chain_runs']} projects)."]
        elif x["all_stored_confirmed"]:
            L += ["", f"**{s}: every stored verified result is confirmed** ({x['confirmed']} of {x['stored_verified']})."]
        else:
            L += ["", f"**{s}: MISMATCH**: {x['stored_verified']} stored as verified, {x['confirmed']} confirmed, "
                      f"{x['regression']} regressions."]
    shas = {tuple(r[s]["framework_sha"]) for s in ("strict", "fallback") if r[s]["framework_sha"]}
    if len(shas) > 1:
        L += ["", "**Warning: the two settings were re-verified with different framework versions.**"]
    return "\n".join(L) + "\n"


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description="Headline numbers of the latest runs (stored runs only).")
    ap.add_argument("--runs", default=str(ROOT / "runs"), help="the runs folder (default: <repo>/runs)")
    ap.add_argument("--out-dir", default=str(ROOT / "docs" / "analysis"), help="where metrics.md / metrics.json go")
    args = ap.parse_args(argv)
    runs = Path(args.runs).resolve()
    if not runs.is_dir():
        print(f"error: {runs} is not a folder", file=sys.stderr)
        return 2
    rep = build(runs)
    out = Path(args.out_dir)
    out.mkdir(parents=True, exist_ok=True)
    (out / "metrics.json").write_text(json.dumps(rep, indent=2, ensure_ascii=False, sort_keys=True) + "\n", encoding="utf-8")
    (out / "metrics.md").write_text(render(rep), encoding="utf-8")
    h = rep["headline"]
    print(f"[metrics] {len(rep['projects_with_chain'])} projects with chain runs; "
          f"verified end to end: strict {h['strict']['end to end']['mean']:.1f}, fallback {h['fallback']['end to end']['mean']:.1f} "
          f"of {h['fallback']['specs']['mean']:.0f} specs -> {out / 'metrics.md'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
