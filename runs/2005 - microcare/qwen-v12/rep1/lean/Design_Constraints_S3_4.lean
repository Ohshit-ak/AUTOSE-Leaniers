import ContractForge
open ContractForge

-- Design Constraints/S3#4: The system should generate message with two option "Continue - Yes/No" while the user trying to create a new VSP with an existing name, If the user press Yes the system will allow the user to enter the same, if not the system wont allow the new entry to save.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  vspName : String
  existingVSPs : List String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vspName ≠ ""
  post := fun i o => (o.accepted = true ↔
    (o.message = "Continue - Yes" ↔ i.vspName ∈ i.existingVSPs) ∧
    o.message = "Continue - No" → o.accepted = false) ∧
    (o.message = "Continue - Yes" →
      ∃ x ∈ i.existingVSPs, x = i.vspName) ∧
    (o.message = "Continue - No" →
      i.vspName ∉ i.existingVSPs)

example : Spec.pre { vspName := "VSP1", existingVSPs := ["VSP1", "VSP2"] } ∧ Spec.post { vspName := "VSP1", existingVSPs := ["VSP1", "VSP2"] } { accepted := true, message := "" } := by
  unfold Spec; decide
