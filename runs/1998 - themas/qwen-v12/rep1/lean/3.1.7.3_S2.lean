import ContractForge
open ContractForge

-- 3.1.7.3/S2: If the system detects an invalid temperature, this process shall output a continuous series of alternating 500 Hz and 700 Hz beeps on the supervisor's computer.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  temperature : Nat
  deriving DecidableEq, Repr

structure Output where
  beepFrequency : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperature = 0 -- Assume temperature 0 is valid for this example
  post := fun i o => (o.beepFrequency = 500 ↔ i.temperature ≠ 0) ∧
                     (o.beepFrequency = 700 ↔ i.temperature ≠ 0) ∧
                     (o.beepFrequency = 500 → o.beepFrequency ≠ 700) ∧
                     (o.beepFrequency = 700 → o.beepFrequency ≠ 500)

example : Spec.pre { temperature := 0 } ∧ Spec.post { temperature := 0 } { beepFrequency := 0 } := by
  unfold Spec; decide
