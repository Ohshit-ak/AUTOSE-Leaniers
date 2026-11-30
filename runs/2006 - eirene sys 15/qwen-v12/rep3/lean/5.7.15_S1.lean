import ContractForge
open ContractForge

-- 5.7.15/S1: The Cab radio equipment shall be capable of withstanding the following changes to the main and backup power supplies without interrupting normal operation: (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  mainPowerSupply  : Nat  -- power supply level
  backupPowerSupply : Nat  -- power supply level
  deriving DecidableEq, Repr

structure Output where
  normalOperation : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mainPowerSupply ≥ 10 ∧ i.backupPowerSupply ≥ 10
  post := fun i o => o.normalOperation = true ↔
    (i.mainPowerSupply = 0 ∨ i.backupPowerSupply = 0 → o.normalOperation = false) ∧
    (i.mainPowerSupply ≠ 0 ∧ i.backupPowerSupply ≠ 0 → o.normalOperation = true)

example : Spec.pre { mainPowerSupply := 15, backupPowerSupply := 15 } ∧
          Spec.post { mainPowerSupply := 15, backupPowerSupply := 15 }
                    { normalOperation := true } := by
  unfold Spec; decide
