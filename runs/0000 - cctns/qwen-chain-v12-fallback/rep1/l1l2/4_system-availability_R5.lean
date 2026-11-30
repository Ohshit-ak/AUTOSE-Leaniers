import ContractForge
open ContractForge

-- 4/system-availability/R5: In the event of any software or hardware failure, it must be possible to restore the System (with inline synchronization) within no more than <xx> hours.

-- L0 spec

structure Input where
  failedAttempts : Nat
  systemState    : String
  deriving DecidableEq, Repr

structure Output where
  restored       : Bool
  systemState    : String
  recoveryTime   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.failedAttempts
  post := fun i o =>
    o.restored = true ↔
    (i.failedAttempts + 1 ≤ 24 ∧
     o.systemState = i.systemState ∧
     1 ≤ o.recoveryTime ∧ o.recoveryTime ≤ 24)

example : Spec.pre { failedAttempts := 2, systemState := "running" } ∧
          Spec.post { failedAttempts := 2, systemState := "running" }
                    { restored := true, systemState := "running", recoveryTime := 12 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { restored := x.failedAttempts + 1 ≤ 24,
    systemState := x.systemState,
    recoveryTime := if x.failedAttempts + 1 ≤ 24 then x.failedAttempts + 1 else 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
