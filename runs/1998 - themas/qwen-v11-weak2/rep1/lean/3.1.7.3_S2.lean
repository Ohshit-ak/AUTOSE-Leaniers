import ContractForge
open ContractForge

-- 3.1.7.3/S2: If the system detects an invalid temperature, this process shall output a continuous series of alternating 500 Hz and 700 Hz beeps on the supervisor's computer.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  invalidTemperature : Bool
  previousFrequency  : Nat
  deriving DecidableEq, Repr

structure Output where
  beepFrequency : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.invalidTemperature
  post := fun i o => (o.beepFrequency = 500 ↔ i.previousFrequency = 700) ∧
                     (o.beepFrequency = 700 ↔ i.previousFrequency = 500)

example : Spec.pre { invalidTemperature := true, previousFrequency := 700 } ∧
          Spec.post { invalidTemperature := true, previousFrequency := 700 }
                    { beepFrequency := 500 } := by
  unfold Spec; decide

example : Spec.pre { invalidTemperature := true, previousFrequency := 500 } ∧
          Spec.post { invalidTemperature := true, previousFrequency := 500 }
                    { beepFrequency := 700 } := by
  unfold Spec; decide
