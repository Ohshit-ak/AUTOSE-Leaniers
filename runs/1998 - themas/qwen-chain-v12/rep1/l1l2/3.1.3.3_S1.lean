import ContractForge
open ContractForge

-- 3.1.3.3/S1: Two types of temperature data shall be recognized from the thermostats: 1) the temperature setting and 2) the current temperature.

-- L0 spec

structure Input where
  temperatureSetting : Nat
  currentTemperature : Nat
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  currentTemperature : Nat
  temperatureSetting : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.processed = true ∧
                     (o.currentTemperature = i.currentTemperature ∧
                      o.temperatureSetting = i.temperatureSetting)

example : Spec.pre { temperatureSetting := 22, currentTemperature := 20 } ∧
          Spec.post { temperatureSetting := 22, currentTemperature := 20 }
                    { processed := true, currentTemperature := 20, temperatureSetting := 22 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processed := true,
    currentTemperature := x.currentTemperature,
    temperatureSetting := x.temperatureSetting }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
