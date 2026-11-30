import ContractForge
open ContractForge

-- Design Constraints/S3#4: The system should generate message with two option "Continue - Yes/No" while the user trying to create a new VSP with an existing name, If the user press Yes the system will allow the user to enter the same, if not the system wont allow the new entry to save.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  vspName : String
  deriving DecidableEq, Repr

structure Output where
  vspName : String
  continue : Bool
  message : String
  deriving DecidableEq, Repr

-- The system checks if the VSP name already exists and provides a "Continue - Yes/No" option.
def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => (o.message = "Continue - Yes/No" ↔ i.vspName ≠ "") ∧
                     (o.continue = true ↔ i.vspName ≠ "" ∧ o.message = "Continue - Yes/No") ∧
                     (o.continue = false → o.message = "VSP name already exists. Entry not allowed.") ∧
                     (o.vspName = i.vspName)

example : Spec.pre { vspName := "existingName" } ∧
          Spec.post { vspName := "existingName" }
                    { continue := true, message := "Continue - Yes/No" } := by
  unfold Spec; decide
