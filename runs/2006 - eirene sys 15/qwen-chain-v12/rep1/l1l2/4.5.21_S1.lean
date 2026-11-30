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
  batteryRequirement : Nat
  deriving DecidableEq, Repr

-- IMPL: Table 4-7

-- Define the duty cycles for each call type
def dutyCycles : List (String × Nat × Nat) :=
  [ ("voice", 10, 20),
    ("data", 5, 15) ]

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => 
    let (callType, transmitDutyCycle, receiveDutyCycle) := 
      dutyCycles.getD 0 ("unknown", 0, 0);
    o.batteryRequirement = (transmitDutyCycle + receiveDutyCycle) * 10

example : Spec.pre { transmitDutyCycle := 10, receiveDutyCycle := 20, callType := "voice" } ∧
          Spec.post { transmitDutyCycle := 10, receiveDutyCycle := 20, callType := "voice" }
                    { batteryRequirement := 300 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { batteryRequirement := (dutyCycles.getD x.callType (0, 0, 0).1 + dutyCycles.getD x.callType (0, 0, 0).2) * 10 }
