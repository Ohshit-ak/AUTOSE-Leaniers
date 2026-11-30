import ContractForge
open ContractForge

-- 4.1.3.4b: Before authomatic transition to Shunting, ETCS shall request confirmation from the driver.

-- L0 spec

structure Input where
  driverConfirmed : Bool
  deriving DecidableEq, Repr

structure Output where
  driverConfirmed : Bool
  shuntingStarted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverConfirmed = false
  post := fun i o => (o.driverConfirmed = i.driverConfirmed) ∧
                     (o.shuntingStarted = true ↔ o.driverConfirmed = true)

example : Spec.pre { driverConfirmed := false } ∧ Spec.post { driverConfirmed := false } { driverConfirmed := false, shuntingStarted := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { driverConfirmed := x.driverConfirmed,
    shuntingStarted := decide (x.driverConfirmed = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
