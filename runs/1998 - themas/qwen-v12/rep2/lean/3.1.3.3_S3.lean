import ContractForge
open ContractForge

-- 3.1.3.3/S3: A current temperature value that is received from an individual thermostat shall be compared to the valid temperature range values.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  temperature : Nat
  validRange  : { min : Nat, max : Nat } := { min := 0, max := 100 }
  deriving DecidableEq, Repr

structure Output where
  withinRange : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.withinRange = (i.temperature ≥ i.validRange.min ∧ i.temperature ≤ i.validRange.max)

example : Spec.pre { temperature := 25, validRange := { min := 0, max := 100 } } ∧
          Spec.post { temperature := 25, validRange := { min := 0, max := 100 } }
                    { withinRange := true } := by
  unfold Spec; decide
