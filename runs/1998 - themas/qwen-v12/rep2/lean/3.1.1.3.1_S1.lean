import ContractForge
open ContractForge

-- 3.1.1.3.1/S1: There shall be a maximum number of heating or cooling u nits that can be on at any given time.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  maxUnits : Nat
  unitsOn  : Nat
  deriving DecidableEq, Repr

structure Output where
  unitsOn : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.maxUnits ∧ i.unitsOn ≤ i.maxUnits
  post := fun i o => o.unitsOn = i.unitsOn ∧ i.unitsOn ≤ i.maxUnits

example : Spec.pre { maxUnits := 5, unitsOn := 3 } ∧
          Spec.post { maxUnits := 5, unitsOn := 3 }
                    { unitsOn := 3 } := by
  unfold Spec; decide
