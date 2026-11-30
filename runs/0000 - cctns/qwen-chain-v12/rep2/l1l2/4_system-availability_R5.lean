import ContractForge
open ContractForge

-- 4/system-availability/R5: In the event of any software or hardware failure, it must be possible to restore the System (with inline synchronization) within no more than <xx> hours.

-- L0 spec

structure Input where
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  failedAttempts : Nat
  restored       : Bool
  timeToRestore  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < 24
  post := fun i o => o.restored = true ∧
                     o.failedAttempts = i.failedAttempts + 1 ∧
                     0 < o.timeToRestore ∧ o.timeToRestore ≤ 24

example : Spec.pre { failedAttempts := 0 } ∧
          Spec.post { failedAttempts := 0 }
                    { restored := true, failedAttempts := 1, timeToRestore := 12 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { failedAttempts := x.failedAttempts + 1,
    restored := true,
    timeToRestore := if x.failedAttempts + 1 < 24 then x.failedAttempts + 1 else 24 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
