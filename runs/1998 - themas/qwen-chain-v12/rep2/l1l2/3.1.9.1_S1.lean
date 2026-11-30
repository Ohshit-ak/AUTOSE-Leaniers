import ContractForge
open ContractForge

-- 3.1.9.1/S1: The THEMAS system shall provide the supervisor a mechanism to change the temperature setting of any of the thermostats in the system.

-- L0 spec

structure Input where
  thermostatId : Nat
  newSetting   : Nat
  deriving DecidableEq, Repr

structure Output where
  success      : Bool
  newSetting   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.thermostatId < 1000 ∧ 0 < i.newSetting ∧ i.newSetting < 100
  post := fun i o => (o.success = true ↔
    0 < i.newSetting ∧ i.newSetting < 100) ∧
    (o.success = false → o.newSetting = i.newSetting) ∧
    o.newSetting = if o.success then i.newSetting else o.newSetting

example : Spec.pre { thermostatId := 123, newSetting := 75 } ∧
          Spec.post { thermostatId := 123, newSetting := 75 }
                    { success := true, newSetting := 75 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := decide (0 < x.newSetting ∧ x.newSetting < 100),
    newSetting := if decide (0 < x.newSetting ∧ x.newSetting < 100) then x.newSetting else x.newSetting }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
