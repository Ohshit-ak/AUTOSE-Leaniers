import ContractForge
open ContractForge

-- 3.2.5/S3: Reconfiguration procedures must exist, to change the observing environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  environment : String
  changes     : List String
  deriving DecidableEq, Repr

structure Output where
  environment : String
  changes     : List String
  newEnv      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.changes ≠ []
  post := fun i o => o.environment = i.environment ∧
                     o.changes = i.changes ∧
                     o.newEnv ≠ i.environment ∧
                     o.newEnv = i.environment ++ " (reconfigured)"

example : Spec.pre { environment := "current", changes := ["change1", "change2"] } ∧
          Spec.post { environment := "current", changes := ["change1", "change2"] }
                    { environment := "current", changes := ["change1", "change2"], newEnv := "current (reconfigured)" } := by
  unfold Spec; decide
