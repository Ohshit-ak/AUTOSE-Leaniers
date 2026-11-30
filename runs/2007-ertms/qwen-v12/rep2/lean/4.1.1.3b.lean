import ContractForge
open ContractForge

-- 4.1.1.3b: It shall also be possible, to allow the driver to change the adhesion conditions; in this case information from trackside has priority.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  adhesionConditions : String
  tracksideInfo      : String
  deriving DecidableEq, Repr

structure Output where
  adhesionConditions : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.adhesionConditions ≠ "" ∧ i.tracksideInfo ≠ ""
  post := fun i o => (o.adhesionConditions = i.adhesionConditions ↔ i.tracksideInfo = i.adhesionConditions) ∧
                     (o.adhesionConditions = i.tracksideInfo ↔ i.tracksideInfo ≠ i.adhesionConditions)

example : Spec.pre { adhesionConditions := "a", tracksideInfo := "good" } ∧ Spec.post { adhesionConditions := "a", tracksideInfo := "good" } { adhesionConditions := "good" } := by
  unfold Spec; decide
