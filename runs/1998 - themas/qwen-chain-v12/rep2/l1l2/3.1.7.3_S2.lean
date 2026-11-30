import ContractForge
open ContractForge

-- 3.1.7.3/S2: If the system detects an invalid temperature, this process shall output a continuous series of alternating 500 Hz and 700 Hz beeps on the supervisor's computer.

-- L0 spec

structure Input where
  invalidTemperature : Bool
  previousBeepFrequency : Nat
  deriving DecidableEq, Repr

structure Output where
  beepFrequency : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.invalidTemperature
  post := fun i o => (o.beepFrequency = 500 ↔ i.previousBeepFrequency = 700) ∧
                     (o.beepFrequency = 700 ↔ i.previousBeepFrequency = 500)

example : Spec.pre { invalidTemperature := true, previousBeepFrequency := 700 } ∧
          Spec.post { invalidTemperature := true, previousBeepFrequency := 700 }
                    { beepFrequency := 500 } := by
  unfold Spec; decide

example : Spec.pre { invalidTemperature := true, previousBeepFrequency := 500 } ∧
          Spec.post { invalidTemperature := true, previousBeepFrequency := 500 }
                    { beepFrequency := 700 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { beepFrequency := if x.previousBeepFrequency = 700 then 500 else if x.previousBeepFrequency = 500 then 700 else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
