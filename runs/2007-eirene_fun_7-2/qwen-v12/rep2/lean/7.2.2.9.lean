import ContractForge
open ContractForge

-- 7.2.2.9: 7.2.2.9 If the system is not able to connect the call, an audible and visual indication shall be provided to the user. (M) Send Railway emergency call
-- compiles: True · rejects_bad_example: False · checked: False

structure CallRequest where
  user   : String
  number : String
  deriving DecidableEq, Repr

structure Output where
  indication : Bool
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract CallRequest Output where
  pre  := fun i => i.number.length = 7 ∧ i.number.toList.all Char.isDigit = true
  post := fun i o => (o.indication = true ↔ i.number ≠ "1234567") ∧
                     (o.message = "Call not connected." ↔ o.indication = true) ∧
                     o.message = "Call connected." ↔ o.indication = false

example : Spec.pre { user := "user1", number := "1234567" } ∧
          Spec.post { user := "user1", number := "1234567" }
                    { indication := false, message := "Call connected." } := by
  unfold Spec; decide
