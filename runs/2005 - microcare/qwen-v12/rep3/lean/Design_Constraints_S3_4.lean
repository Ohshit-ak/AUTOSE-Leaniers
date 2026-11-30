import ContractForge
open ContractForge

-- Design Constraints/S3#4: The system should generate message with two option "Continue - Yes/No" while the user trying to create a new VSP with an existing name, If the user press Yes the system will allow the user to enter the same, if not the system wont allow the new entry to save.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  name : String
  existingNames : List String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o =>
    (o.message = "Continue - Yes/No" ↔ i.name ∈ i.existingNames) ∧
    (o.accepted = true ↔
      (o.message = "Continue - Yes/No" ∧ o.message.toList.any (· == 'Y')) ∨
      (o.message = "" ∧ i.name ∉ i.existingNames))

example : Spec.pre { name := "VSP1", existingNames := ["VSP1", "VSP2"] } ∧ Spec.post { name := "VSP1", existingNames := ["VSP1", "VSP2"] } { accepted := true, message := "Continue - Yes/No" } := by
  unfold Spec; decide
