import ContractForge
open ContractForge

-- 4.5.21/S1: For determining battery requirements, the transmit/receive duty cycles used shall be as shown in table 4-7 for each call type.
-- compiles: True · rejects_bad_example: True · checked: True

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
