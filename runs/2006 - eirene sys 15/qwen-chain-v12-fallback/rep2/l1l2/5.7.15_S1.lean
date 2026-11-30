import ContractForge
open ContractForge

-- 5.7.15/S1: The Cab radio equipment shall be capable of withstanding the following changes to the main and backup power supplies without interrupting normal operation: (M)

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { normalOperation := decide ((x.mainPower - 10 ≤ x.mainPower ∧ x.mainPower ≤ x.backupPower + 10) ∧
    (x.backupPower - 10 ≤ x.backupPower ∧ x.backupPower ≤ x.mainPower + 10)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
