import ContractForge
open ContractForge

-- 9.2.1.2: 9.2.1.2 Each mobile shall be identified by a unique telephone number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  telephoneNumber : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (1 ≤ i.telephoneNumber.length ∧ i.telephoneNumber.length ≤ 15 ∧
     i.telephoneNumber.toList.all Char.isDigit = true)

example : Spec.pre { telephoneNumber := "123456789012345" } ∧
          Spec.post { telephoneNumber := "123456789012345" }
                    { valid := true } := by
  unfold Spec; decide
