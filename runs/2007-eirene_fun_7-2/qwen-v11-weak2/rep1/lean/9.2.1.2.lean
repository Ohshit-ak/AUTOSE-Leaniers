import ContractForge
open ContractForge

-- 9.2.1.2: 9.2.1.2 Each mobile shall be identified by a unique telephone number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  telephoneNumber : String
  valid           : Bool
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => (o.valid = true ↔
    (10 ≤ i.telephoneNumber.length ∧ i.telephoneNumber.length ≤ 11 ∧
     i.telephoneNumber.toList.all Char.isDigit = true)) ∧
    (o.valid = false ↔ i.telephoneNumber.length < 10 ∨ i.telephoneNumber.length > 11 ∨
     i.telephoneNumber.toList.any (· ≠ '0') = true)

example : Spec.pre { telephoneNumber := "", valid := true } ∧ Spec.post { telephoneNumber := "", valid := true } { valid := false } := by
  unfold Spec; decide
