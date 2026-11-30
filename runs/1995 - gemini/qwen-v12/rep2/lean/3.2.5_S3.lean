import ContractForge
open ContractForge

-- 3.2.5/S3: Reconfiguration procedures must exist, to change the observing environment.
-- compiles: True · rejects_bad_example: False · checked: False

structure Input where
  config : String
  env    : String
  deriving DecidableEq, Repr

structure Output where
  config : String
  env    : String
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.config ≠ "" ∧ i.env ≠ ""
  post := fun i o => o.success ↔
    (i.config = o.config ∧ i.env = o.env)

example : Spec.pre { config := "newConfig", env := "newEnv" } ∧
          Spec.post { config := "newConfig", env := "newEnv" }
                    { config := "newConfig", env := "newEnv", success := true } := by
  unfold Spec; decide
