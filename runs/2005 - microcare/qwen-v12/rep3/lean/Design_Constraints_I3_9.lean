import ContractForge
open ContractForge

-- Design Constraints/I3#9: The system should save the user information only if the Password and Verify password values are equal
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  username : String
  password : String
  verifyPassword : String
  deriving DecidableEq, Repr

structure Output where
  saved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.password = i.verifyPassword
  post := fun i o => o.saved = true ↔ i.password = i.verifyPassword

example : Spec.pre { username := "user1", password := "pass123", verifyPassword := "pass123" } ∧
          Spec.post { username := "user1", password := "pass123", verifyPassword := "pass123" }
                    { saved := true } := by
  unfold Spec; decide
