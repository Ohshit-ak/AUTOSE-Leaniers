import ContractForge
open ContractForge

-- 3.10.1.2: Default values shall be harmonised values, permanently stored in all ERTMS/ETCS on board equipment
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  harmonisedValues : Nat
  deriving DecidableEq, Repr

structure Output where
  harmonisedValues : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.harmonisedValues = 0
  post := fun i o => o.harmonisedValues = i.harmonisedValues

example : Spec.pre { harmonisedValues := 0 } ∧
          Spec.post { harmonisedValues := 0 } { harmonisedValues := 0 } := by
  unfold Spec; decide
