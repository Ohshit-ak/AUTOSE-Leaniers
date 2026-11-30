import ContractForge
open ContractForge

-- 3.1.1.3.1/S1: There shall be a maximum number of heating or cooling u nits that can be on at any given time.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  maxUnits : Nat
  unitStatus : List Bool
  deriving DecidableEq, Repr

structure Output where
  unitStatus : List Bool
  deriving DecidableEq, Repr

def ValidUnit (i : Input) (b : Bool) : Bool :=
  b = true

def Spec : Contract Input Output where
  pre  := fun i => i.maxUnits > 0 ∧ i.unitStatus.Nodup ∧ i.unitStatus.length ≤ i.maxUnits
  post := fun i o => o.unitStatus.length ≤ i.maxUnits ∧
                     (o.unitStatus = i.unitStatus.filter (ValidUnit i))

example : Spec.pre { maxUnits := 5, unitStatus := [] } ∧ Spec.post { maxUnits := 5, unitStatus := [] } { unitStatus := [] } := by
  unfold Spec; decide
