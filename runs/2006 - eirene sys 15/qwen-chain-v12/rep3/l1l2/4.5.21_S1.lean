import ContractForge
open ContractForge

-- 4.5.21/S1: For determining battery requirements, the transmit/receive duty cycles used shall be as shown in table 4-7 for each call type.

-- L0 spec

structure Input where
  dutyCycleTransmit : Nat
  dutyCycleReceive  : Nat
  deriving DecidableEq, Repr

structure Output where
  batteryRequirement : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.batteryRequirement = 
    (i.dutyCycleTransmit + i.dutyCycleReceive) * 10  -- Assuming a constant factor for conversion

example : Spec.pre { dutyCycleTransmit := 5, dutyCycleReceive := 7 } ∧
          Spec.post { dutyCycleTransmit := 5, dutyCycleReceive := 7 }
                    { batteryRequirement := 120 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { batteryRequirement := (x.dutyCycleTransmit + x.dutyCycleReceive) * 10 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
