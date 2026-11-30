import ContractForge
open ContractForge

-- 5.7.15/S1: The Cab radio equipment shall be capable of withstanding the following changes to the main and backup power supplies without interrupting normal operation: (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mainPower  : Nat  -- in volts
  backupPower: Nat  -- in volts
  deriving DecidableEq, Repr

structure Output where
  normalOperation : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mainPower > 0 ∧ i.backupPower > 0
  post := fun i o => o.normalOperation ↔
    (i.mainPower - 10 ≤ i.mainPower ∧ i.mainPower ≤ i.backupPower + 10) ∧
    (i.backupPower - 10 ≤ i.backupPower ∧ i.backupPower ≤ i.mainPower + 10)

example : Spec.pre { mainPower := 120, backupPower := 115 } ∧
          Spec.post { mainPower := 120, backupPower := 115 }
                    { normalOperation := true } := by
  unfold Spec; decide
