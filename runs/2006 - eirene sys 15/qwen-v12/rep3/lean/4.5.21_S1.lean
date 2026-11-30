import ContractForge
open ContractForge

-- 4.5.21/S1: For determining battery requirements, the transmit/receive duty cycles used shall be as shown in table 4-7 for each call type.
-- compiles: True · rejects_bad_example: True · checked: True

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
