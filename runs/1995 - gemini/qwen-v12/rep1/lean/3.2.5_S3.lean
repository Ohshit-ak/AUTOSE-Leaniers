import ContractForge
open ContractForge

-- 3.2.5/S3: Reconfiguration procedures must exist, to change the observing environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  config : String
  changes : List String
  deriving DecidableEq, Repr

structure Output where
  config : String
  applied : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.config ≠ "" ∧ i.changes ≠ []
  post := fun i o => (o.applied = true ↔
    i.changes.all (fun c => c = i.config) = true)

example : Spec.pre { config := "env1", changes := ["env1", "env2"] } ∧ Spec.post { config := "env1", changes := ["env1", "env2"] } { config := "env1", applied := false } := by
  unfold Spec; decide
