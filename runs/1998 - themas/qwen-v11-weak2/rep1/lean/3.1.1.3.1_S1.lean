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

def Spec : Contract Input Output where
  pre  := fun i => i.maxUnits > 0 ∧ i.unitStatus.Nodup
  post := fun i o => o.unitStatus.length ≤ i.maxUnits ∧
                     (∀ b ∈ o.unitStatus, b = i.unitStatus.contains b) ∧
                     (o.unitStatus.length < i.unitStatus.length →
                      o.unitStatus.length = i.maxUnits ∧
                      o.unitStatus.Nodup)

example : Spec.pre { maxUnits := 5, unitStatus := [] } ∧ Spec.post { maxUnits := 5, unitStatus := [] } { unitStatus := [] } := by
  unfold Spec; decide
