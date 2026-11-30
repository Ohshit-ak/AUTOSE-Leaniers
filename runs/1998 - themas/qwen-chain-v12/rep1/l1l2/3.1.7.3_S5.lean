import ContractForge
open ContractForge

-- 3.1.7.3/S5: If the system detects a temperature limit has been exceeded, this process shall output a continuous series of alternating 1000 Hz and 1500 Hz beeps on the supervisor's computer.

-- L0 spec

structure Input where
  temperatureLimitExceeded : Bool
  temperature : Nat
  limit : Nat
  deriving DecidableEq, Repr

structure Output where
  beepFrequency : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperatureLimitExceeded = true ∧ i.temperature > i.limit
  post := fun i o => (o.beepFrequency = 1000 ∨ o.beepFrequency = 1500) ∧
                     (o.beepFrequency = 1000 ↔ i.temperature % 2 = 0) ∧
                     (o.beepFrequency = 1500 ↔ i.temperature % 2 = 1)

example : Spec.pre { temperatureLimitExceeded := true, temperature := 101, limit := 100 } ∧
         ¬ Spec.post { temperatureLimitExceeded := true, temperature := 101, limit := 100 } { beepFrequency := 1000 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { beepFrequency := if x.temperature % 2 = 0 then 1000 else if x.temperature % 2 = 1 then 1500 else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
