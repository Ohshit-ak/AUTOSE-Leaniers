import ContractForge
open ContractForge

-- 3.2.5/S3: Reconfiguration procedures must exist, to change the observing environment.
-- compiles: True · rejects_bad_example: None · checked: True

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
  pre  := fun i => i.environment ≠ "" ∧ i.changes.Nodup
  post := fun i o => o.environment = i.environment ∧
                     o.changes = i.changes ∧
                     o.newEnv ≠ "" ∧
                     (o.newEnv = i.environment ∧ o.changes = []) ∨
                     (∃ c ∈ o.changes, o.newEnv = i.environment.replace c "new" )

example : Spec.pre { environment := "dev", changes := [] } ∧ Spec.post { environment := "dev", changes := [] } { environment := "dev", changes := [], newEnv := "dev" } := by
  unfold Spec; decide
