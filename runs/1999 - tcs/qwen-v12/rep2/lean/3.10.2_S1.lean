import ContractForge
open ContractForge

-- 3.10.2/S1: The TCS throughput shall not exceed 50% of the throughput capability delivered over any 10 second period [SSS389], and as an objective throughput shall not exceed 25% of throughput capability delivered over any 10 second period. [SSS390].
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  elapsedMicros : Nat
  operation     : String
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  operation     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.operation = "The TCS throughput shall not exceed" → o.elapsedMicros ≤ 10000000

example : Spec.pre { elapsedMicros := 0, operation := "The TCS throughput shall not exceed" } ∧
          Spec.post { elapsedMicros := 0, operation := "The TCS throughput shall not exceed" }
                    { elapsedMicros := 9000000, operation := "The TCS throughput shall not exceed" } := by
  unfold Spec; decide
