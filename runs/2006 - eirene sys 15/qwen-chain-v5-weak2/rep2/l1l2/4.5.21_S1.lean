import ContractForge
open ContractForge

-- 4.5.21/S1: For determining battery requirements, the transmit/receive duty cycles used shall be as shown in table 4-7 for each call type.

-- L0 spec

structure Input where
  transmitDutyCycle : Nat
  receiveDutyCycle  : Nat
  callType         : String
  deriving DecidableEq, Repr

structure Output where
  requiredBattery : Nat
  deriving DecidableEq, Repr

-- Define the transmit and receive duty cycles for each call type
def dutyCycles : String → Nat × Nat
| "voice"    => (50, 20)
| "data"    => (30, 40)
| "emergency" => (70, 10)
| _         => (0, 0) -- Default case if call type is not recognized

def Spec : Contract Input Output where
  pre  := fun i => i.callType ∈ ["voice", "data", "emergency"]
  post := fun i o => o.requiredBattery = 
    (i.transmitDutyCycle * 60 + i.receiveDutyCycle * 60) / 
    (dutyCycles i.callType).1 + (dutyCycles i.callType).2

example : Spec.pre { transmitDutyCycle := 5, receiveDutyCycle := 20, callType := "voice" } ∧ Spec.post { transmitDutyCycle := 5, receiveDutyCycle := 20, callType := "voice" } { requiredBattery := 50 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { requiredBattery := (x.transmitDutyCycle * 60 + x.receiveDutyCycle * 60) / 
    (dutyCycles x.callType).1 + (dutyCycles x.callType).2 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
