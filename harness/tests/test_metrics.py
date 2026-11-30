"""evaluation/metrics.py: headline numbers of the latest runs (L0 v11, chain-v5 strict / fallback,
re-verification after PO3).

Synthetic run folders in a temporary directory cover the sums, the seed spread, the
real-or-noise rule and the re-verification section. The last class recomputes the published
numbers from the real stored runs and is skipped when `runs/` is not there. No Lean, no model."""
import json
import sys
import tempfile
import unittest
from pathlib import Path

HARNESS = Path(__file__).resolve().parent.parent
ROOT = HARNESS.parent
for p in (HARNESS, ROOT / "evaluation"):
    if str(p) not in sys.path:
        sys.path.insert(0, str(p))

import metrics as M  # noqa: E402


def write(path: Path, obj) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj), encoding="utf-8")


def rec(i, ok=True, trivial=False, harness_only=False):
    """One chain record: one component, verified end to end when `ok`, a PO3 failure otherwise."""
    e = {"id": i, "kind": "requirement", "seconds": 1.0, "spec_check": {"trivial": trivial},
         "l1": {"success": True, "mode": "single", "attempts": 0, "contracts": ["Spec"]},
         "l2": [{"contract": "Spec", "success": ok, "attempts": 1, "harness_only": harness_only,
                 "fields": {"harness": ["a"] if harness_only else [], "model": [] if harness_only else ["a"]},
                 **({} if ok else {"error_class": "po3"})}]}
    if ok:
        e["system_theorem"], e["full_check"] = "t", True
    return e


def totals_for(n_confirmed, n_not=0):
    return {"confirmed": n_confirmed, "regression": 0, "unexpected-pass": 0, "still-failing": 0,
            "not-claimed": n_not, "missing-file": 0}


def make_reverify(run: Path, per_rep_confirmed, sha="aaaa", commit="c1"):
    write(run / "reverify-after-po3" / "reverify.json", {
        "environment": {"framework_sha": sha, "git_commit": commit}, "date": "2026-11-29 10:00:00",
        "runs": [{"totals": totals_for(n)} for n in per_rep_confirmed]})


class Fixture(unittest.TestCase):
    """Two projects.

    P1: 4 specs per seed. strict verifies 3 (one trivial, one fails PO3), fallback verifies all 4.
    P2: 3 specs per seed, all verified in both settings; one of them is written by the harness alone.
    So the totals are: specs 7; strict verified 6, fallback 7; non-trivial 5 / 6; model wrote code 4 / 5.
    """

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.runs = Path(self.tmp.name)
        # L0 v11: one run per project
        write(self.runs / "P1" / "qwen-v11" / "rep1" / "specs.json", {"results": [
            {"id": f"a{k}", "compiles": k < 4, "rejects_bad_example": k < 2} for k in range(5)]})
        write(self.runs / "P1" / "qwen-v11" / "rep1" / "review.json", {
            "a0": {"status": "pass"}, "a1": {"status": "pass"}, "a2": {"status": "pass"},
            "a3": {"status": "flag"}, "a4": {"status": "fail"}})
        write(self.runs / "P2" / "qwen-v11" / "rep1" / "specs.json", {"results": [
            {"id": f"b{k}", "compiles": True} for k in range(3)]})
        write(self.runs / "P2" / "qwen-v11" / "rep1" / "review.json", {f"b{k}": {"status": "pass"} for k in range(3)})
        # a project with no chain run at all (its specs never reached L1)
        write(self.runs / "P3" / "qwen-v11" / "rep1" / "specs.json", {"results": [{"id": "c0", "compiles": False}]})
        write(self.runs / "P3" / "qwen-v11" / "rep1" / "review.json", {"c0": {"status": "fail"}})

        for k in (1, 2, 3):
            p1_strict = [rec("a0", trivial=True), rec("a1"), rec("a2"), rec("a3", ok=False)]
            p1_fallback = [rec("a0", trivial=True), rec("a1"), rec("a2"), rec("a3")]
            p2 = [rec("b0"), rec("b1"), rec("b2", harness_only=True)]
            write(self.runs / "P1" / "qwen-chain-v5" / f"rep{k}" / "l1l2.json", p1_strict)
            write(self.runs / "P1" / "qwen-chain-v5-fallback" / f"rep{k}" / "l1l2.json", p1_fallback)
            write(self.runs / "P2" / "qwen-chain-v5" / f"rep{k}" / "l1l2.json", p2)
            write(self.runs / "P2" / "qwen-chain-v5-fallback" / f"rep{k}" / "l1l2.json", p2)
        # re-verification: 3 seeds, everything stored as verified is confirmed
        make_reverify(self.runs / "P1" / "qwen-chain-v5", [3, 3, 3])
        make_reverify(self.runs / "P2" / "qwen-chain-v5", [3, 3, 3])
        make_reverify(self.runs / "P1" / "qwen-chain-v5-fallback", [4, 4, 4])
        make_reverify(self.runs / "P2" / "qwen-chain-v5-fallback", [3, 3, 3])
        self.rep = M.build(self.runs)

    def tearDown(self):
        self.tmp.cleanup()


class Compare(unittest.TestCase):
    def test_non_overlapping_ranges_are_real(self):
        self.assertEqual(M.compare([5, 6, 5], [8, 7, 9])["verdict"], "real")
        self.assertEqual(M.compare([8, 7, 9], [5, 6, 5])["verdict"], "real")

    def test_overlapping_ranges_are_noise(self):
        self.assertEqual(M.compare([5, 6, 5], [6, 7, 7])["verdict"], "noise")
        self.assertEqual(M.compare([5, 5, 5], [5, 5, 5])["verdict"], "noise")

    def test_single_run_cannot_be_judged(self):
        self.assertEqual(M.compare([5], [9, 9, 9])["verdict"], "cannot judge")
        self.assertEqual(M.compare([], [])["verdict"], "cannot judge")

    def test_difference_is_fallback_minus_strict(self):
        self.assertAlmostEqual(M.compare([3, 3, 3], [4, 4, 4])["diff"], 1.0)
        self.assertAlmostEqual(M.compare([4, 4, 4], [3, 3, 3])["diff"], -1.0)

    def test_stat_and_format(self):
        self.assertEqual(M.stat([1, 2, 3]), {"mean": 2, "min": 1, "max": 3, "values": [1, 2, 3]})
        self.assertEqual(M.fmt([6, 6, 6]), "6.00 (6–6)")
        self.assertEqual(M.fmt([]), "-")


class Numbers(Fixture):
    def test_l0_totals_cover_every_project_with_an_l0_run(self):
        t = self.rep["l0"]["totals"]
        self.assertEqual((t["entries"], t["compile"], t["L0.5 pass"], t["L0.5 flag"], t["L0.5 fail"]), (9, 7, 6, 1, 2))   # compile: 4 + 3 + 0
        self.assertEqual(set(self.rep["l0"]["rows"]), {"P1", "P2", "P3"})

    def test_projects_without_a_chain_run_are_left_out_of_the_chain_numbers(self):
        self.assertEqual(self.rep["projects_with_chain"], ["P1", "P2"])

    def test_headline_is_each_seeds_total_over_the_projects(self):
        h = self.rep["headline"]
        self.assertEqual(h["strict"]["specs"]["values"], [7, 7, 7])
        self.assertEqual(h["strict"]["end to end"]["values"], [6, 6, 6])
        self.assertEqual(h["fallback"]["end to end"]["values"], [7, 7, 7])
        self.assertEqual(h["strict"]["end to end, non-trivial spec"]["values"], [5, 5, 5])
        self.assertEqual(h["fallback"]["end to end, non-trivial spec"]["values"], [6, 6, 6])
        self.assertEqual(h["strict"]["end to end, non-trivial spec, model wrote code"]["values"], [4, 4, 4])
        self.assertEqual(h["fallback"]["end to end, non-trivial spec, model wrote code"]["values"], [5, 5, 5])
        self.assertEqual(self.rep["seeds"], {"strict": 3, "fallback": 3})

    def test_headline_difference_is_real_when_the_seed_ranges_do_not_overlap(self):
        c = self.rep["headline_compare"]["end to end"]
        self.assertEqual(c["verdict"], "real")
        self.assertAlmostEqual(c["diff"], 1.0)

    def test_per_project_only_the_real_difference_is_marked(self):
        pp = self.rep["per_project"]
        self.assertEqual(pp["P1"]["verdict"], "real")      # strict 3,3,3 against fallback 4,4,4
        self.assertEqual(pp["P2"]["verdict"], "noise")     # 3,3,3 against 3,3,3
        text = M.render(self.rep)
        section3 = text.split("## 3.")[1].split("## 4.")[0]
        self.assertIn("| P1 |", section3)
        self.assertNotIn("| P2 |", section3)

    def test_failure_class_absent_from_one_setting_counts_as_zero(self):
        self.assertEqual(self.rep["failures"]["strict"]["l2"]["po3"]["values"], [1, 1, 1])
        self.assertNotIn("po3", self.rep["failures"]["fallback"]["l2"])
        self.assertEqual(self.rep["failure_compare"]["l2"]["po3"]["verdict"], "real")
        self.assertIn("| po3 | 1.00 (1–1) | 0.00 (0–0) |", M.render(self.rep))

    def test_output_is_deterministic(self):
        a = json.dumps(M.build(self.runs), sort_keys=True)
        b = json.dumps(M.build(self.runs), sort_keys=True)
        self.assertEqual(a, b)
        self.assertEqual(M.render(M.build(self.runs)), M.render(M.build(self.runs)))


class ReverifySection(Fixture):
    def test_everything_confirmed(self):
        r = self.rep["reverify"]
        self.assertEqual((r["strict"]["stored_verified"], r["strict"]["confirmed"]), (18, 18))
        self.assertEqual((r["fallback"]["stored_verified"], r["fallback"]["confirmed"]), (21, 21))
        self.assertTrue(r["strict"]["complete"] and r["strict"]["all_stored_confirmed"])
        self.assertIn("every stored verified result is confirmed", M.render(self.rep))

    def test_a_missing_confirmation_is_a_mismatch(self):
        make_reverify(self.runs / "P1" / "qwen-chain-v5", [3, 3, 2])
        rep = M.build(self.runs)
        self.assertFalse(rep["reverify"]["strict"]["all_stored_confirmed"])
        self.assertIn("strict: MISMATCH", M.render(rep))

    def test_a_regression_is_a_mismatch(self):
        p = self.runs / "P2" / "qwen-chain-v5" / "reverify-after-po3" / "reverify.json"
        data = json.loads(p.read_text())
        data["runs"][0]["totals"]["regression"] = 1
        p.write_text(json.dumps(data))
        self.assertFalse(M.build(self.runs)["reverify"]["strict"]["all_stored_confirmed"])

    def test_no_report_means_not_re_verified(self):
        for q in (self.runs / "P1" / "qwen-chain-v5", self.runs / "P2" / "qwen-chain-v5"):
            (q / "reverify-after-po3" / "reverify.json").unlink()
        rep = M.build(self.runs)
        self.assertEqual(rep["reverify"]["strict"]["projects_with_report"], 0)
        self.assertIn("strict: not re-verified", M.render(rep))

    def test_a_partial_report_set_is_flagged_incomplete(self):
        (self.runs / "P2" / "qwen-chain-v5" / "reverify-after-po3" / "reverify.json").unlink()
        rep = M.build(self.runs)
        self.assertFalse(rep["reverify"]["strict"]["complete"])
        text = M.render(rep)
        self.assertIn("strict: re-verification is incomplete", text)
        self.assertIn("(1 of 2 projects)", text)

    def test_different_framework_versions_are_warned_about(self):
        make_reverify(self.runs / "P1" / "qwen-chain-v5", [3, 3, 3], sha="bbbb")
        make_reverify(self.runs / "P2" / "qwen-chain-v5", [3, 3, 3], sha="bbbb")
        self.assertIn("different framework versions", M.render(M.build(self.runs)))


class Cli(Fixture):
    def test_main_writes_both_files(self):
        out = self.runs / "_out"
        self.assertEqual(M.main(["--runs", str(self.runs), "--out-dir", str(out)]), 0)
        self.assertEqual(json.loads((out / "metrics.json").read_text())["seeds"], {"strict": 3, "fallback": 3})
        self.assertIn("# Metrics: latest runs only", (out / "metrics.md").read_text())

    def test_missing_runs_folder_exits_2(self):
        self.assertEqual(M.main(["--runs", str(self.runs / "nope"), "--out-dir", str(self.runs / "_o")]), 2)

    def test_a_folder_without_l1l2_json_is_not_a_crash(self):
        (self.runs / "P3" / "qwen-chain-v5" / "rep1").mkdir(parents=True)
        self.assertEqual(M.build(self.runs)["projects_with_chain"], ["P1", "P2"])


REAL = ROOT / "runs"
HAVE_REAL = all((REAL / d / "qwen-chain-v5-fallback" / "rep3" / "l1l2.json").exists()
                for d in ("0000 - gamma j", "2009 - video search", "2007-ertms"))


@unittest.skipUnless(HAVE_REAL, "needs the stored runs")
class PublishedNumbers(unittest.TestCase):
    """The totals that `results.md` publishes must come out of the stored runs."""

    @classmethod
    def setUpClass(cls):
        cls.rep = M.build(REAL)

    def test_l0_funnel(self):
        t = self.rep["l0"]["totals"]
        self.assertEqual(t["entries"], 718)
        self.assertEqual(t["compile"], 609)
        self.assertEqual(t["L0.5 pass"], 517)

    def test_sixteen_projects_reach_l1(self):
        self.assertEqual(len(self.rep["projects_with_chain"]), 16)

    def test_published_end_to_end(self):
        h = self.rep["headline"]
        self.assertEqual(h["fallback"]["specs"]["mean"], 517)
        self.assertAlmostEqual(h["strict"]["end to end"]["mean"], 390.33, places=2)
        self.assertAlmostEqual(h["fallback"]["end to end"]["mean"], 400.67, places=2)
        self.assertAlmostEqual(h["strict"]["end to end, non-trivial spec"]["mean"], 193.33, places=2)
        self.assertAlmostEqual(h["fallback"]["end to end, non-trivial spec"]["mean"], 200.0, places=2)

    def test_reverify_agrees_with_the_stored_flags_where_a_report_exists(self):
        for s, r in self.rep["reverify"].items():
            if r["complete"]:
                self.assertTrue(r["all_stored_confirmed"], s)


if __name__ == "__main__":
    unittest.main()
