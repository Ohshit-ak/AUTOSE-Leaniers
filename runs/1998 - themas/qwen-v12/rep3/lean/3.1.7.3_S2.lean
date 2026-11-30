import ContractForge
open ContractForge

-- 3.1.7.3/S2: If the system detects an invalid temperature, this process shall output a continuous series of alternating 500 Hz and 700 Hz beeps on the supervisor's computer.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  temperature : Nat
  deriving DecidableEq, Repr

structure Output where
  beeps : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperature = 0 -- Assume temperature 0 is valid for this example
  post := fun i o => (o.beeps.length % 2 = 1) ∧
                     (o.beeps.length > 0) ∧
                     (o.beeps = [500, 700]^(o.beeps.length / 2) ++ [500]) ∧
                     (o.beeps.length = 500 :: 700 :: o.beeps.drop 2)

example : Spec.pre { temperature := 0 } ∧
          Spec.post { temperature := 0 }
                     { beeps := [500, 700, 500] } := by
  unfold Spec; decide
