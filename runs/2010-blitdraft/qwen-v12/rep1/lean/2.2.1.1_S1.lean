import ContractForge
open ContractForge

-- 2.2.1.1/S1: The Project Team must demonstrate mockups of UI changes to project stakeholders early in the development process.
-- compiles: True · rejects_bad_example: True · checked: True

structure Mockup where
  description : String
  changes     : List String
  stakeholders : List String
  deriving DecidableEq, Repr

structure Input where
  mockups : List Mockup
  deriving DecidableEq, Repr

structure Output where
  demonstrated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mockups.length > 0
  post := fun i o => o.demonstrated = true ↔
    ∃ m ∈ i.mockups, m.description ≠ "" ∧ m.changes.Nodup ∧ m.stakeholders.Nodup

example : Spec.pre { mockups := [{ description := "New login screen", changes := ["background color", "font size"], stakeholders := ["John", "Jane"] }] } ∧
          Spec.post { mockups := [{ description := "New login screen", changes := ["background color", "font size"], stakeholders := ["John", "Jane"] }] }
                    { demonstrated := true } := by
  unfold Spec; decide
