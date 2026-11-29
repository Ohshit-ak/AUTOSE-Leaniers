"""reverify.py: re-verification of stored chain-path results.

Text-only tests (no Lean) cover the parsing, the guards and the classification. The last class runs Lean
on a real passing file and on tampered copies of it; it is skipped when `lake` is missing."""
import json
import shutil
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

HARNESS = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(HARNESS))
HAS_LEAN = shutil.which("lake") is not None

import reverify as R  # noqa: E402

# A real passing result (video search REQ-2, chain-v5): the file `chain_pipeline.lean_file` writes.
SPEC = """structure Input where
  sites : List String
  updateFailed : Bool
  deriving DecidableEq, Repr

structure Output where
  updatedSites : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sites.length > 0 ∧ ¬i.updateFailed
  post := fun i o => o.updatedSites = i.sites ↔ ¬i.updateFailed

example : Spec.pre { sites := ["site1", "site2"], updateFailed := false } ∧
          Spec.post { sites := ["site1", "site2"], updateFailed := false } { updatedSites := ["site1", "site2"] } := by
  unfold Spec; decide"""

FILE = """import ContractForge
open ContractForge

-- REQ-2: Database of torrent sites can be updated via the internet.
-- L0 spec
%s
-- L1 architecture (mode=single, success=True)
-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩
-- L2 Spec (success=True)
def SpecImpl (x : Input) : Output :=
  { updatedSites := if ¬x.updateFailed then x.sites else [] }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]
-- end to end (checked=True)
theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
""" % SPEC

AX_OUT = "'system_ok' depends on axioms: [propext, Classical.choice, Quot.sound]"


def task(**kw):
    t = {"id": "REQ-2", "stored": True, "contracts": ["Spec"], "spec_text": SPEC,
         "claimed_in_record": True, "path": "/x/REQ-2.lean", "text": FILE}
    t.update(kw)
    return t


class ParseAxioms(unittest.TestCase):
    def test_none(self):
        self.assertEqual(R.parse_axioms("'system_ok' does not depend on any axioms"), [])

    def test_list(self):
        self.assertEqual(R.parse_axioms(AX_OUT), ["propext", "Classical.choice", "Quot.sound"])

    def test_list_over_several_lines(self):
        out = "'system_ok' depends on axioms: [propext,\n  Classical.choice,\n  sorryAx]"
        self.assertEqual(R.parse_axioms(out), ["propext", "Classical.choice", "sorryAx"])

    def test_missing_message(self):
        self.assertIsNone(R.parse_axioms("warning: something else"))

    def test_axiom_problems(self):
        self.assertEqual(R.axiom_problems(["propext", "Quot.sound"]), [])
        self.assertEqual(R.axiom_problems([]), [])
        self.assertTrue(R.axiom_problems(["propext", "sorryAx"])[0].endswith("sorryAx"))
        self.assertTrue(R.axiom_problems(None))


class Sections(unittest.TestCase):
    def test_split(self):
        s = R.split_sections(FILE)
        self.assertEqual(R.norm(s["l0"]), R.norm(SPEC))
        self.assertEqual(R.norm(s["e2e"]),
                         R.norm("theorem system_ok : Spec.Satisfies SpecImpl := Contract.refines_sound po2 SpecImpl_ok"))

    def test_missing_markers(self):
        self.assertEqual(R.split_sections("def Spec := 1"), {"l0": "", "e2e": ""})

    def test_claims_system_ok(self):
        self.assertTrue(R.claims_system_ok(FILE))
        self.assertFalse(R.claims_system_ok("-- theorem system_ok : True\n"))
        self.assertFalse(R.claims_system_ok("theorem po2 : True := trivial\n"))


class StaticProblems(unittest.TestCase):
    def test_good_file_has_no_problem(self):
        self.assertEqual(R.static_problems(FILE, SPEC, ["Spec"]), [])

    def test_sorry_is_found(self):
        bad = FILE.replace("discharge_po3 [Spec, SpecImpl]", "sorry")
        self.assertTrue(any("sorry" in p for p in R.static_problems(bad, SPEC, ["Spec"])))

    def test_sorry_in_a_comment_is_not_a_loophole(self):
        ok = FILE.replace("-- L2 Spec (success=True)", "-- L2 Spec (success=True) no sorry here")
        self.assertEqual(R.static_problems(ok, SPEC, ["Spec"]), [])

    def test_axiom_and_native_decide_are_found(self):
        self.assertTrue(any("axiom" in p for p in R.static_problems(FILE + "\naxiom cheat : False\n", SPEC, ["Spec"])))
        bad = FILE.replace("discharge_po3 [Spec, SpecImpl]", "native_decide")
        self.assertTrue(any("native_decide" in p for p in R.static_problems(bad, SPEC, ["Spec"])))

    def test_changed_spec_is_found(self):
        bad = FILE.replace("i.sites.length > 0", "True")
        self.assertTrue(any("differs from the spec" in p for p in R.static_problems(bad, SPEC, ["Spec"])))

    def test_unknown_spec_id(self):
        self.assertTrue(any("not found" in p for p in R.static_problems(FILE, None, ["Spec"])))

    def test_weaker_final_claim_is_found(self):
        bad = FILE.replace("theorem system_ok : Spec.Satisfies SpecImpl :=\n  Contract.refines_sound po2 SpecImpl_ok",
                           "theorem system_ok : True :=\n  trivial")
        self.assertTrue(any("final claim" in p for p in R.static_problems(bad, SPEC, ["Spec"])))

    def test_changed_po3_statement_is_found(self):
        bad = FILE.replace("theorem SpecImpl_ok : Spec.Satisfies SpecImpl", "theorem SpecImpl_ok : True")
        self.assertTrue(any("PO3 statement" in p for p in R.static_problems(bad, SPEC, ["Spec"])))

    def test_missing_po2_is_found(self):
        bad = FILE.replace("theorem po2 : Contract.Refines Spec Spec", "theorem po2 : True")
        self.assertTrue(any("PO2" in p for p in R.static_problems(bad, SPEC, ["Spec"])))

    def test_spec_defined_twice(self):
        # Strict on purpose: chain-path files have no namespaces, so a second `def Spec` is never
        # legitimate, even inside a `namespace` block.
        for extra in ("\ndef Spec : Nat := 1\n", "\nnamespace X\ndef Spec : Nat := 1\nend X\n"):
            probs = R.static_problems(FILE + extra, SPEC, ["Spec"])
            self.assertTrue(any("`def Spec` appears 2 times" in p for p in probs), extra)

    def test_text_after_the_final_claim_is_found(self):
        probs = R.static_problems(FILE + "\ntheorem extra : True := trivial\n", SPEC, ["Spec"])
        self.assertTrue(any("final claim" in p for p in probs))

    def test_wrong_number_of_contracts(self):
        self.assertTrue(any("1 or 2 contracts" in p for p in R.static_problems(FILE, SPEC, ["A", "B", "C"])))


class Classify(unittest.TestCase):
    def test_table(self):
        self.assertEqual(R.classify(True, True, True), "confirmed")
        self.assertEqual(R.classify(True, True, False), "regression")
        self.assertEqual(R.classify(False, True, True), "unexpected-pass")
        self.assertEqual(R.classify(None, True, True), "unexpected-pass")
        self.assertEqual(R.classify(False, True, False), "still-failing")
        self.assertEqual(R.classify(True, False, False), "not-claimed")
        self.assertEqual(R.classify(None, False, False), "not-claimed")


class EntryWithFakeLean(unittest.TestCase):
    """reverify_entry with Lean replaced by a canned answer."""

    def run_entry(self, t, check):
        with mock.patch.object(R, "lean_recheck", return_value=check):
            return R.reverify_entry(t)

    GOOD = {"compiles": True, "axioms": ["propext", "Quot.sound"], "error": ""}

    def test_confirmed(self):
        r = self.run_entry(task(), self.GOOD)
        self.assertEqual((r["status"], r["problems"]), ("confirmed", []))

    def test_lean_rejects_is_a_regression(self):
        r = self.run_entry(task(), {"compiles": False, "axioms": None, "error": "type mismatch\nmore"})
        self.assertEqual(r["status"], "regression")
        self.assertIn("Lean rejects the file: type mismatch", r["problems"][0])

    def test_non_standard_axiom_is_a_regression(self):
        r = self.run_entry(task(), {"compiles": True, "axioms": ["sorryAx"], "error": ""})
        self.assertEqual(r["status"], "regression")

    def test_guard_failure_even_if_lean_accepts(self):
        r = self.run_entry(task(text=FILE.replace("i.sites.length > 0", "True")), self.GOOD)
        self.assertEqual(r["status"], "regression")

    def test_unexpected_pass(self):
        self.assertEqual(self.run_entry(task(stored=False), self.GOOD)["status"], "unexpected-pass")

    def test_still_failing(self):
        r = self.run_entry(task(stored=False), {"compiles": False, "axioms": None, "error": "boom"})
        self.assertEqual(r["status"], "still-failing")

    def test_not_claimed_never_runs_lean(self):
        with mock.patch.object(R, "lean_recheck", side_effect=AssertionError("must not run")):
            r = R.reverify_entry(task(claimed_in_record=False, stored=False, text=FILE))
        self.assertEqual(r["status"], "not-claimed")

    def test_missing_file(self):
        r = self.run_entry(task(text=None), self.GOOD)
        self.assertEqual(r["status"], "missing-file")

    def test_file_without_system_ok(self):
        r = self.run_entry(task(text="theorem po2 : True := trivial\n", stored=True), self.GOOD)
        self.assertEqual(r["status"], "not-claimed")


class RunFolder(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        self.l0 = self.root / "l0"
        self.l0.mkdir()
        (self.l0 / "specs.json").write_text(json.dumps(
            {"results": [{"id": "REQ-2", "lean_predicate": SPEC}, {"id": "REQ-9", "lean_predicate": SPEC}]}))
        self.rep = self.root / "run" / "rep1"
        (self.rep / "l1l2").mkdir(parents=True)
        recs = [
            {"id": "REQ-2", "l1": {"contracts": ["Spec"]}, "system_theorem": "x", "full_check": True},
            {"id": "REQ-9", "l1": {"contracts": []}, "full_check": None},
        ]
        (self.rep / "l1l2.json").write_text(json.dumps(recs))
        (self.rep / "l1l2" / "REQ-2.lean").write_text(FILE)
        (self.rep / "chain_meta.json").write_text(json.dumps({"l0_run": str(self.l0), "git_commit": "abc"}))

    def tearDown(self):
        self.tmp.cleanup()

    def test_find_reps(self):
        self.assertEqual(R.find_reps(self.rep), [self.rep])
        self.assertEqual(R.find_reps(self.rep.parent), [self.rep])
        self.assertEqual(R.find_reps(self.root), [])

    def test_lean_file_name_matches_chain_pipeline(self):
        self.assertEqual(R.lean_file_name("5.3/R4"), "5.3_R4.lean")
        self.assertEqual(R.lean_file_name("REQ-1#2"), "REQ-1_2.lean")

    def test_l0_run_from_meta_and_override(self):
        self.assertEqual(R.resolve_l0_run(self.rep, None), self.l0)
        (self.rep / "chain_meta.json").unlink()
        self.assertIsNone(R.resolve_l0_run(self.rep, None))
        self.assertEqual(R.resolve_l0_run(self.rep, str(self.l0)), self.l0)

    def test_main_reports_and_exit_status(self):
        good = {"compiles": True, "axioms": [], "error": ""}
        with mock.patch.object(R, "lean_recheck", return_value=good):
            code = R.main([str(self.rep.parent), "--jobs", "1"])
        self.assertEqual(code, 0)
        out = json.loads((self.rep.parent / "reverify" / "reverify.json").read_text())
        t = out["runs"][0]["totals"]
        self.assertEqual((t["confirmed"], t["not-claimed"]), (1, 1))
        self.assertIn("confirmed", (self.rep.parent / "reverify" / "reverify.md").read_text())
        bad = {"compiles": False, "axioms": None, "error": "boom"}
        with mock.patch.object(R, "lean_recheck", return_value=bad):
            self.assertEqual(R.main([str(self.rep), "--jobs", "1", "--out", str(self.root / "o2")]), 1)
        self.assertEqual(json.loads((self.root / "o2" / "reverify.json").read_text())["runs"][0]["totals"]["regression"], 1)

    def test_main_without_l0_run_exits_2(self):
        (self.rep / "chain_meta.json").unlink()
        self.assertEqual(R.main([str(self.rep), "--jobs", "1", "--out", str(self.root / "o3")]), 2)

    def test_main_on_empty_folder_exits_2(self):
        self.assertEqual(R.main([str(self.root / "l0"), "--jobs", "1"]), 2)

    def test_only_filters_ids(self):
        tasks = R.build_tasks(self.rep, R.load_specs(self.l0), ["REQ-9"])
        self.assertEqual([t["id"] for t in tasks], ["REQ-9"])


@unittest.skipUnless(HAS_LEAN, "needs lake")
class RealLean(unittest.TestCase):
    """The real thing: a passing file is confirmed, tampered copies are not."""

    def entry(self, text, **kw):
        return R.reverify_entry(task(text=text, **kw))

    def test_real_result_is_confirmed(self):
        r = self.entry(FILE)
        self.assertEqual((r["status"], r["problems"]), ("confirmed", []))
        self.assertTrue(set(r["axioms"]) <= R.STANDARD_AXIOMS)

    def test_sorry_is_a_regression(self):
        r = self.entry(FILE.replace("discharge_po3 [Spec, SpecImpl]", "sorry"))
        self.assertEqual(r["status"], "regression")
        self.assertTrue(any("sorry" in p for p in r["problems"]))

    def test_wrong_implementation_is_a_regression(self):
        bad = FILE.replace("if ¬x.updateFailed then x.sites else []", "[]")
        r = self.entry(bad)
        self.assertEqual(r["status"], "regression")
        self.assertFalse(r["compiles"])

    def test_changed_spec_is_a_regression(self):
        r = self.entry(FILE.replace("i.sites.length > 0 ∧ ", ""))
        self.assertEqual(r["status"], "regression")
        self.assertTrue(any("differs from the spec" in p for p in r["problems"]))


if __name__ == "__main__":
    unittest.main()
