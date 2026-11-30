import ContractForge
open ContractForge

-- 11.3.9/S1: The result of the registration procedure shall be sent back to the mobile.
-- compiles: True · rejects_bad_example: True · checked: True

structure PhoneNumber where
  number : String
  deriving DecidableEq, Repr

structure Mobile where
  number : String
  deriving DecidableEq, Repr

structure Input where
  name : String
  number : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  number : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.number ≠ ""
  post := fun i o => (o.success = true ↔
    i.number = o.number) ∧
    (o.success = false → o.message = "Invalid mobile number")

example : Spec.pre { name := "Alice", number := "1234567890" } ∧
          Spec.post { name := "Alice", number := "1234567890" }
                    { success := true, message := "", number := "1234567890" } := by
  unfold Spec; decide
