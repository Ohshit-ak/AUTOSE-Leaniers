import ContractForge
open ContractForge

-- Design Constraints/S3#4: The system should generate message with two option "Continue - Yes/No" while the user trying to create a new VSP with an existing name, If the user press Yes the system will allow the user to enter the same, if not the system wont allow the new entry to save.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vspName : String
  accept  : Bool
  deriving DecidableEq, Repr

structure Output where
  vspName : String
  accept  : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o =>
    (o.message = "Continue - Yes/No" ↔ i.vspName ≠ "") ∧
    (o.accept = true ↔ i.vspName = "") ∧
    (o.accept = false → o.vspName = i.vspName)

example : Spec.pre { vspName := "", accept := false } ∧ Spec.post { vspName := "", accept := false } { vspName := "", accept := true, message := "" } := by
  unfold Spec; decide
