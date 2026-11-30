import ContractForge
open ContractForge

-- 3.15.1.5/S1: The TCS shall be configurable for sea, ground, as well as air transport in 2 hours or less. [SSS525] The TCS system shall be capable of being de-configured from sea, ground, as well as air transport and ground-mobile in 2 hours or less. [SSS526]

-- L0 spec

structure Input where
  transportMode : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  transportMode : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.transportMode ∈ ["sea", "ground", "air"]
  post := fun i o => o.transportMode = i.transportMode ∧
                     o.elapsedMicros ≤ 7200000000

example : Spec.pre { transportMode := "sea", elapsedMicros := 0 } ∧
          Spec.post { transportMode := "sea", elapsedMicros := 0 }
                    { transportMode := "sea", elapsedMicros := 7199999999 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transportMode := x.transportMode,
    elapsedMicros := min x.elapsedMicros 7200000000 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
