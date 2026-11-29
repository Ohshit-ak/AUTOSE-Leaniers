"""Cohen's κ between the two human raters of the P8 fidelity sample.

    python evaluation/kappa.py [docs/analysis/p8_fidelity.csv] [--a rater1 --b rater2]
    python evaluation/kappa.py --weak      # weak_r1 / weak_r2: under-specified vs simple

Labels (rubric: docs/analysis/p8_fidelity.md): faithful | adds | omits | wrong; also accepted as
F / A / O / W (any case). A row counts only when both raters filled it in; blank rows are listed
as "not yet rated". Prints κ over the four labels, κ for the binary split faithful vs not, the
observed agreement and the confusion matrix. No model is involved: the rater columns are for
people only.

With --weak: the second question, asked of the weak and copy-ok rows only (`n/a` elsewhere): is
the weak spec under-specified (the requirement asks for more than `post` says) or is the
requirement legitimately simple (a copy is the right implementation)? Labels under-specified |
simple (U / S). Prints κ, and per strength class the share each rater calls under-specified,
scaled to that class's population (weak / copy-ok accepted specs of the run the sample was drawn
from; --population weak=N,copy-ok=M to give it) to estimate how many of all weak specs are really
under-specified. The sample is stratified, so the estimate is per class, then summed.
"""
import argparse
import csv
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LABELS = ["faithful", "adds", "omits", "wrong"]
ALIASES = {"f": "faithful", "a": "adds", "o": "omits", "w": "wrong", "faithful": "faithful",
           "adds": "adds", "adds condition": "adds", "omits": "omits", "omits condition": "omits",
           "wrong": "wrong"}


WEAK_LABELS = ["under-specified", "simple"]
WEAK_ALIASES = {"u": "under-specified", "under-specified": "under-specified", "underspecified": "under-specified",
                "under specified": "under-specified", "s": "simple", "simple": "simple",
                "legitimately simple": "simple"}


def norm_weak(v: str):
    v = (v or "").strip().lower()
    if not v or v == "n/a":
        return None
    if v not in WEAK_ALIASES:
        raise ValueError(f"unknown label {v!r} (use one of {', '.join(WEAK_LABELS)})")
    return WEAK_ALIASES[v]


def population(run_name: str = "qwen-v11") -> dict:
    """{strength class: accepted specs} over the run the P8 sample is drawn from."""
    sys.path.insert(0, str(ROOT / "evaluation"))
    import p8_grounding as G
    out = Counter()
    for _, run in G.v11_runs(run_name):
        for r in G.accepted(run):
            out[((r.get("l05") or {}).get("strength") or {}).get("class") or "unknown"] += 1
    return dict(out)


def weak_report(rows: list, a: str, b: str, pop: dict) -> int:
    pairs, blank = [], 0
    for r in rows:
        if r.get("strength_class") not in ("weak", "copy-ok"):
            continue
        x, y = norm_weak(r.get(a)), norm_weak(r.get(b))
        if x is None or y is None:
            blank += 1
        else:
            pairs.append((r["strength_class"], x, y))
    print(f"weak / copy-ok rows rated by both: {len(pairs)}; not yet rated: {blank}")
    if not pairs:
        print(f"not yet rated: fill in {a} / {b} (under-specified | simple) on the weak and copy-ok rows")
        return 0
    xa, xb = [p[1] for p in pairs], [p[2] for p in pairs]
    print(f"observed agreement {sum(x == y for x, y in zip(xa, xb)) / len(pairs):.2f}")
    print(f"Cohen's κ (under-specified vs simple): {cohen_kappa(xa, xb):.3f}")
    est = {a: 0.0, b: 0.0, "both": 0.0}
    for cls in ("weak", "copy-ok"):
        ps = [p for p in pairs if p[0] == cls]
        if not ps:
            continue
        n = pop.get(cls, 0)
        sh = {a: sum(p[1] == "under-specified" for p in ps) / len(ps),
              b: sum(p[2] == "under-specified" for p in ps) / len(ps),
              "both": sum(p[1] == p[2] == "under-specified" for p in ps) / len(ps)}
        for k in est:
            est[k] += sh[k] * n
        print(f"{cls}: {len(ps)} rated of {n} accepted; under-specified: {a} {sh[a]:.0%}, {b} {sh[b]:.0%}, "
              f"both {sh['both']:.0%}")
    total = sum(pop.get(c, 0) for c in ("weak", "copy-ok"))
    print(f"estimated under-specified of all {total} weak + copy-ok specs: {a} {est[a]:.0f}, {b} {est[b]:.0f}, "
          f"both raters {est['both']:.0f} (the rest: legitimately simple)")
    return 0


def norm(v: str):
    v = (v or "").strip().lower()
    if not v:
        return None
    if v not in ALIASES:
        raise ValueError(f"unknown label {v!r} (use one of {', '.join(LABELS)})")
    return ALIASES[v]


def cohen_kappa(a, b) -> float:
    """κ = (p_o − p_e) / (1 − p_e) for two equal-length label lists."""
    n = len(a)
    if n == 0:
        return float("nan")
    po = sum(x == y for x, y in zip(a, b)) / n
    ca, cb = Counter(a), Counter(b)
    pe = sum(ca[k] * cb[k] for k in set(ca) | set(cb)) / (n * n)
    return 1.0 if pe == 1 else (po - pe) / (1 - pe)


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description="Cohen's kappa for the P8 fidelity ratings")
    ap.add_argument("csv", nargs="?", default=str(ROOT / "docs" / "analysis" / "p8_fidelity.csv"))
    ap.add_argument("--a", default="rater1")
    ap.add_argument("--b", default="rater2")
    ap.add_argument("--weak", action="store_true", help="rate weak_r1 / weak_r2 (under-specified vs simple)")
    ap.add_argument("--population", help="weak=N,copy-ok=M (default: counted from runs/*/qwen-v11/rep1)")
    args = ap.parse_args(argv)
    rows = list(csv.DictReader(open(args.csv, encoding="utf-8")))
    if args.weak:
        a = "weak_r1" if args.a == "rater1" else args.a
        b = "weak_r2" if args.b == "rater2" else args.b
        pop = (dict((k, int(v)) for k, v in (x.split("=") for x in args.population.split(",")))
               if args.population else population())
        return weak_report(rows, a, b, pop)
    pairs, blank = [], []
    for r in rows:
        x, y = norm(r.get(args.a)), norm(r.get(args.b))
        if x is None or y is None:
            blank.append(r.get("id"))
        else:
            pairs.append((x, y))
    print(f"{len(rows)} rows; rated by both: {len(pairs)}; not yet rated: {len(blank)}")
    if not pairs:
        print("not yet rated: fill in the rater columns (see the rubric in docs/analysis/p8_fidelity.md)")
        return 0
    a, b = [p[0] for p in pairs], [p[1] for p in pairs]
    po = sum(x == y for x, y in pairs) / len(pairs)
    print(f"observed agreement {po:.2f}")
    print(f"Cohen's κ (4 labels): {cohen_kappa(a, b):.3f}")
    fa, fb = [x == "faithful" for x in a], [y == "faithful" for y in b]
    print(f"Cohen's κ (faithful vs not): {cohen_kappa(fa, fb):.3f}")
    for name, col in ((args.a, a), (args.b, b)):
        c = Counter(col)
        print(f"{name}: " + ", ".join(f"{k} {c[k]}" for k in LABELS))
    print("confusion (rows " + args.a + ", columns " + args.b + "):")
    print("          " + " ".join(f"{k:>9}" for k in LABELS))
    for x in LABELS:
        print(f"{x:>9} " + " ".join(f"{sum(1 for p in pairs if p == (x, y)):>9}" for y in LABELS))
    return 0


if __name__ == "__main__":
    sys.exit(main())
