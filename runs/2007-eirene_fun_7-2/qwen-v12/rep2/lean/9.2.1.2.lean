import ContractForge
open ContractForge

-- 9.2.1.2: 9.2.1.2 Each mobile shall be identified by a unique telephone number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  number : String
  deriving DecidableEq, Repr

structure Output where
  number : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.number ≠ ""
  post := fun i o => o.number = i.number

example : Spec.pre { number := "1234567890" } ∧
          Spec.post { number := "1234567890" }
                    { number := "1234567890" } := by
  unfold Spec; decide
