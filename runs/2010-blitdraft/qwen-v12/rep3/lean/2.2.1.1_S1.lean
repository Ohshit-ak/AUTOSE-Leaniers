import ContractForge
open ContractForge

-- 2.2.1.1/S1: The Project Team must demonstrate mockups of UI changes to project stakeholders early in the development process.
-- compiles: True · rejects_bad_example: True · checked: True

structure Mockup where
  changes : String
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
    ∃ m ∈ i.mockups, m.changes ≠ "" ∧ m.stakeholders.length > 0

example : Spec.pre { mockups := [{ changes := "New login screen", stakeholders := ["Alice", "Bob"] }] } ∧
          Spec.post { mockups := [{ changes := "New login screen", stakeholders := ["Alice", "Bob"] }] }
                    { demonstrated := true } := by
  unfold Spec; decide
