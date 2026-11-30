import ContractForge
open ContractForge

-- 2.3.1.1/S1: The Project Team shall schedule updates to the production environment only on Tuesdays between 7pm and 7am.

-- L0 spec

structure Input where
  dayOfWeek : Nat -- 0 = Sunday, 1 = Monday, ..., 6 = Saturday
  timeOfDay : Nat -- in minutes since midnight
  deriving DecidableEq, Repr

structure Output where
  scheduled : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dayOfWeek = 2 ∧ 7 * 60 ≤ i.timeOfDay ∧ i.timeOfDay < 7 * 60 + 60
  post := fun i o => o.scheduled = true ↔ (i.dayOfWeek = 2 ∧ 7 * 60 ≤ i.timeOfDay ∧ i.timeOfDay < 7 * 60 + 60)

example : Spec.pre { dayOfWeek := 2, timeOfDay := 7 * 60 + 30 } ∧
          Spec.post { dayOfWeek := 2, timeOfDay := 7 * 60 + 30 }
                    { scheduled := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { scheduled := decide ((x.dayOfWeek = 2 ∧ 7 * 60 ≤ x.timeOfDay ∧ x.timeOfDay < 7 * 60 + 60)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
