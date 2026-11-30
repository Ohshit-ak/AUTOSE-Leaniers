import ContractForge
open ContractForge

-- 3.1.3.3/S4: If the current temperature value is strictly less than the lower value of the valid temperature range or if the received temperature value is strictly greater than the upper value of the valid temperature range, then the THEMAS system shall identify the current temperature value as an invalid temperature and shall output an invalid temperature status.

-- L0 spec

structure Input where
  currentTemp : Nat
  lowerBound  : Nat
  upperBound  : Nat
  deriving DecidableEq, Repr

structure Output where
  status : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.lowerBound < i.upperBound
  post := fun i o => (o.status = true ↔ (i.currentTemp < i.lowerBound ∨ i.currentTemp > i.upperBound))

example : Spec.pre { currentTemp := 25, lowerBound := 20, upperBound := 30 } ∧ Spec.post { currentTemp := 25, lowerBound := 20, upperBound := 30 } { status := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { status := decide ((x.currentTemp < x.lowerBound ∨ x.currentTemp > x.upperBound)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
