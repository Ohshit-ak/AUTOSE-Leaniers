import ContractForge
open ContractForge

-- 3.11.4/I4: TCM denotes Total Corrective Maintenance

-- L0 spec

structure Input where
  failedAttempts : Nat
  totalMaintenance : Nat
  deriving DecidableEq, Repr

structure Output where
  succeeded : Bool
  newAttempts : Nat
  totalMaintenance : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < i.totalMaintenance
  post := fun i o => (o.succeeded = true ↔ i.failedAttempts + 1 < i.totalMaintenance) ∧
                     (o.succeeded = false → o.newAttempts = i.failedAttempts + 1) ∧
                     o.totalMaintenance = i.totalMaintenance

example : Spec.pre { failedAttempts := 3, totalMaintenance := 10 } ∧
          Spec.post { failedAttempts := 3, totalMaintenance := 10 }
                    { succeeded := true, newAttempts := 4, totalMaintenance := 10 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { succeeded := decide (x.failedAttempts + 1 < x.totalMaintenance),
    newAttempts := if x.failedAttempts + 1 < x.totalMaintenance then x.failedAttempts + 1 + 1 else x.failedAttempts + 1,
    totalMaintenance := x.totalMaintenance }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
