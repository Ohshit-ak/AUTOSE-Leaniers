import ContractForge
open ContractForge

-- 3.1.7.3/S5: If the system detects a temperature limit has been exceeded, this process shall output a continuous series of alternating 1000 Hz and 1500 Hz beeps on the supervisor's computer.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  temperatureLimitExceeded : Bool
  temperature : Nat
  limit : Nat
  deriving DecidableEq, Repr

structure Output where
  beeps : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperatureLimitExceeded = true
  post := fun i o => o.beeps.length % 2 = 1 ∧
                     o.beeps.length ≤ 100 ∧
                     o.beeps.length ≥ 10 ∧
                     o.beeps.all (fun b => b = 1000 ∨ b = 1500) ∧
                     (o.beeps.drop 1).all (fun b => b ≠ o.beeps.head)

example : Spec.pre { temperatureLimitExceeded := true, temperature := 101, limit := 100 } ∧
          Spec.post { temperatureLimitExceeded := true, temperature := 101, limit := 100 }
                    { beeps := [1000, 1500, 1000, 1500, 1000, 1500, 1000, 1500, 1000, 1500] } := by
  unfold Spec; decide
