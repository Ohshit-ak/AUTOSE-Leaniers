"""P8 / P11: are the constants of a spec grounded in its requirement? Deterministic, no model.

A spec is *grounded* when every literal constant in its definitions (the `pre` / `post` of
`Spec`, helper `def`s, structure field defaults; never the satisfiability `example`) comes
from the requirement or is derivable from it:

    numbers   0 and 1 (structural: empty / non-empty, `≥ 1`); a number that appears in the
              requirement text or in the parser entry (quantities, constraints), also written
              with thousands separators or as a word ("twenty", "1,000"); n ± 1 of such a number
              (strict vs non-strict bound); n × / ÷ 10, 60, 100, 1000, 3600, 10^6 (unit change:
              dollars → cents, s → ms); lengths, segment lengths and offsets of a format token
              in the text (`MM/DD/YYYY` gives 10, 2, 4, 3, 6, …); 12 when the text names a month
              (`MM`, "month", "date"), 31 when it names a day (`DD`, "day", "date")
    strings   "" ; a literal whose letters/digits (lower-cased) occur in the requirement's
              letters/digits, i.e. it is quoted from the text
    chars     ' ' ; a character that occurs in the requirement text

Everything else is reported: e.g. the gamma j login spec's `"registeredUsername"` (an invented
account) or a `3` failed-attempts threshold that the SRS never states.

    grounded(spec_code, entry, text=None) -> (bool, [ungrounded constants])

`entry` is the parser entry (Requirements/parsed/<doc>.json); `text` optionally adds the
requirement text stored with the spec. Used by evaluation/strength_score.py (P11 payoff 0
when ungrounded).

CLI: python evaluation/p8_grounding.py [-o docs/analysis/p8_grounding.md]
    over every accepted spec of runs/*/qwen-v11/rep1 (checked and accepted in review.json).
"""
import argparse
import json
import re
import sys
from pathlib import Path
from typing import Iterable, List, Optional, Tuple

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "harness"))

import chain_checks as C  # noqa: E402
from validate import code_defs_only  # noqa: E402

# The grounding rules live in the harness (the L0 loop uses them too); re-exported here.
from grounding import (_FORMAT, _SCALES, _SKIP_KEYS, _TEXT_KEYS, _WORDS, _alnum, _collect,  # noqa: E402,F401
                       _mask_strings, constants, derivable_numbers, grounded, source)


# ---------------------------------------------------------------------------
# Stored v11 runs
# ---------------------------------------------------------------------------

def parsed_entries(doc: str) -> dict:
    p = ROOT / "Requirements" / "parsed" / f"{doc}.json"
    if not p.exists():
        return {}
    d = json.loads(p.read_text(encoding="utf-8"))
    return {e["id"]: e for e in d["requirements"] + d["data_dictionary"] + d["use_cases"]}


def accepted(run: Path) -> List[dict]:
    specs = json.loads((run / "specs.json").read_text(encoding="utf-8"))
    rp = run / "review.json"
    review = json.loads(rp.read_text(encoding="utf-8")) if rp.exists() else None
    return [r for r in specs["results"] if r.get("checked") is True
            and (review is None or review.get(r["id"], {}).get("decision") == "accept")]


def v11_runs(run_name: str = "qwen-v11") -> List[Tuple[str, Path]]:
    return [(p.parent.parent.name, p) for p in sorted((ROOT / "runs").glob(f"*/{run_name}/rep1"))
            if (p / "specs.json").exists()]


# ---------------------------------------------------------------------------
# P8 fidelity sample: a deterministic, stratified sample for the human meaning review
# ---------------------------------------------------------------------------

FIDELITY_QUOTA = {"weak": 24, "strong": 33, "copy-ok": 3}   # 60 specs, at least 20 weak
FIDELITY_COLUMNS = ["n", "doc", "id", "kind", "strength_class", "requirement_text", "lean_types",
                    "lean_pre", "lean_post", "auto_hint", "rater1", "rater2", "weak_r1", "weak_r2"]
# weak_r1 / weak_r2: for weak and copy-ok rows only (strong rows say n/a), is the weak spec
# under-specified, or is the requirement legitimately simple? (rubric: p8_fidelity.md)
WEAK_CLASSES = ("weak", "copy-ok")


def _key(doc: str, sid: str) -> str:
    import hashlib
    return hashlib.sha256(f"{doc}\0{sid}".encode("utf-8")).hexdigest()


def fidelity_sample(run_name: str = "qwen-v11") -> List[dict]:
    """Per strength class, round-robin over the SRS (sorted by name), each SRS's specs in
    sha256(doc, id) order, until the class quota is reached. Same stored data → same sample."""
    pools = {}
    for doc, run in v11_runs(run_name):
        for r in accepted(run):
            cls = ((r.get("l05") or {}).get("strength") or {}).get("class") or "unknown"
            pools.setdefault(cls, {}).setdefault(doc, []).append(r)
    picked = []
    for cls, quota in FIDELITY_QUOTA.items():
        docs = {d: sorted(rs, key=lambda r: _key(d, r["id"])) for d, rs in sorted(pools.get(cls, {}).items())}
        k = 0
        while quota and any(docs.values()):
            for d in list(docs):
                if quota and docs[d]:
                    picked.append((d, cls, docs[d].pop(0)))
                    quota -= 1
            k += 1
    return [{"doc": d, "cls": c, "r": r} for d, c, r in picked]


def _one(text: str) -> str:
    return " ".join((text or "").split())


def write_fidelity_csv(path: Path, run_name: str = "qwen-v11") -> List[dict]:
    import csv
    ents_by_doc = {}
    rows = []
    for n, x in enumerate(fidelity_sample(run_name), 1):
        d, r = x["doc"], x["r"]
        ents = ents_by_doc.setdefault(d, parsed_entries(d))
        code = r["lean_predicate"]
        s = C.spec_contract(code_defs_only(code))
        from validate import field_types
        ft = field_types(code_defs_only(code))
        types = "; ".join(f"{st}: " + ", ".join(f"{f} : {_one(t)}" for f, t in fs.items()) for st, fs in ft.items())
        ok, bad = grounded(code, ents.get(r["id"]), r.get("requirement_text"))
        st = (r.get("l05") or {}).get("strength") or {}
        hints = []
        if not ok:
            hints.append("ungrounded constants: " + ", ".join(bad[:6]))
        if st.get("witness"):
            hints.append("copy/constant implementation satisfies it: " + _one(st["witness"]))
        flags = (r.get("l05") or {}).get("flags") or []
        if flags:
            hints.append("L0.5 flags: " + "; ".join(_one(f)[:120] for f in flags[:2]))
        rows.append({"n": n, "doc": d, "id": r["id"], "kind": r["kind"], "strength_class": x["cls"],
                     "requirement_text": _one(r.get("requirement_text")), "lean_types": types,
                     "lean_pre": _one(s.pre) if s else "", "lean_post": _one(s.post) if s else _one(code),
                     "auto_hint": " | ".join(hints), "rater1": "", "rater2": "",
                     **{k: "" if x["cls"] in WEAK_CLASSES else "n/a" for k in ("weak_r1", "weak_r2")}})
    with open(path, "w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=FIDELITY_COLUMNS)
        w.writeheader()
        w.writerows(rows)
    return rows


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--run-name", default="qwen-v11")
    ap.add_argument("--fidelity-csv", help="write the 60-spec P8 fidelity sample (rater columns blank) here and stop")
    ap.add_argument("-o", "--out", help="write the markdown report here (default: print it)")
    args = ap.parse_args(argv)
    if args.fidelity_csv:
        from collections import Counter
        rows = write_fidelity_csv(Path(args.fidelity_csv), args.run_name)
        print(f"{len(rows)} specs -> {args.fidelity_csv}; by class {dict(Counter(r['strength_class'] for r in rows))}; "
              f"{len({r['doc'] for r in rows})} SRS; with an auto hint {sum(bool(r['auto_hint']) for r in rows)}")
        return 0
    rows, examples = [], []
    tot = [0, 0, 0]
    for doc, run in v11_runs(args.run_name):
        ents = parsed_entries(doc)
        specs = accepted(run)
        n_bad, n_const = 0, 0
        for r in specs:
            ok, bad = grounded(r["lean_predicate"], ents.get(r["id"]), r.get("requirement_text"))
            if not ok:
                n_bad += 1
                n_const += len(bad)
                examples.append((doc, r["id"], bad))
        rows.append((doc, len(specs), n_bad, n_const))
        tot = [tot[0] + len(specs), tot[1] + n_bad, tot[2] + n_const]
    lines = ["# P8: grounding of the accepted L0 v11 specs",
             "",
             f"Generated by `evaluation/p8_grounding.py` over `runs/*/{args.run_name}/rep1` (accepted specs:"
             " checked and accepted in review.json). Deterministic, no model. A spec is ungrounded when one",
             "of its constants (numbers, strings, chars in the definitions; not the `example`) does not come",
             "from the requirement text or parser entry; the rules are in the module docstring.",
             "",
             "| SRS | accepted specs | ungrounded specs | ungrounded constants |",
             "|---|---:|---:|---:|"]
    lines += [f"| {d} | {n} | {b} | {c} |" for d, n, b, c in rows]
    lines += [f"| **total** | **{tot[0]}** | **{tot[1]}** ({100 * tot[1] / max(tot[0], 1):.0f} %) | **{tot[2]}** |",
              "", "## Ungrounded specs", "", "| SRS | id | constants not in the requirement |", "|---|---|---|"]
    def cell(bad):
        return ", ".join("`" + b.replace("|", "\\|") + "`" for b in bad[:8]) + (" …" if len(bad) > 8 else "")
    lines += [f"| {d} | `{i}` | {cell(bad)} |" for d, i, bad in examples]
    lines += ["", "Caveats: the rules accept a number that is a unit change or ± 1 of a stated number, so a",
              "grounded spec can still use a stated number in the wrong place; and domain facts the SRS does",
              "not state (a month has at most 12, an e-mail address has an `@`) count as ungrounded unless",
              "the text names them. Read the list, not only the count."]
    text = "\n".join(lines) + "\n"
    if args.out:
        Path(args.out).parent.mkdir(parents=True, exist_ok=True)
        Path(args.out).write_text(text, encoding="utf-8")
    print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
