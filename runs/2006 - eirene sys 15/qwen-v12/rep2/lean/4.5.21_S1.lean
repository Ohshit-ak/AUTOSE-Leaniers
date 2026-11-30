import ContractForge
open ContractForge

-- 4.5.21/S1: For determining battery requirements, the transmit/receive duty cycles used shall be as shown in table 4-7 for each call type.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  callType : String
  transmitDutyCycle : Nat
  receiveDutyCycle : Nat
  deriving DecidableEq, Repr

structure Output where
  batteryRequirement : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType ≠ "" ∧ 0 ≤ i.transmitDutyCycle ∧ i.transmitDutyCycle ≤ 100 ∧
                   0 ≤ i.receiveDutyCycle ∧ i.receiveDutyCycle ≤ 100
  post := fun i o => (o.batteryRequirement = 500 * i.transmitDutyCycle / 100) ∧
                     (o.batteryRequirement = 500 * i.receiveDutyCycle / 100) ↔
                     (i.callType = "voice" ∧ i.transmitDutyCycle = 10 ∧ i.receiveDutyCycle = 5) ∨
                     (i.callType = "data" ∧ i.transmitDutyCycle = 5 ∧ i.receiveDutyCycle = 20)

example : Spec.pre { callType := "a", transmitDutyCycle := 10, receiveDutyCycle := 5 } ∧ Spec.post { callType := "a", transmitDutyCycle := 10, receiveDutyCycle := 5 } { batteryRequirement := 500 } := by
  unfold Spec; decide
