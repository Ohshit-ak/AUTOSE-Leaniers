import ContractForge
open ContractForge

-- 3.1.3.3/S3: A current temperature value that is received from an individual thermostat shall be compared to the valid temperature range values.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  temperature : Nat
  valid_min   : Nat
  valid_max   : Nat
  deriving DecidableEq, Repr

structure Output where
  valid         : Bool
  error_message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.valid_min ≤ i.temperature ∧ i.temperature ≤ i.valid_max
  post := fun i o => o.valid = (i.valid_min ≤ i.temperature ∧ i.temperature ≤ i.valid_max) ∧
                     (o.valid = false → o.error_message ≠ "")

example : Spec.pre { temperature := 25, valid_min := 18, valid_max := 30 } ∧
          Spec.post { temperature := 25, valid_min := 18, valid_max := 30 }
                    { valid := true, error_message := "" } := by
  unfold Spec; decide
