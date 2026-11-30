import ContractForge
open ContractForge

-- 4.3.1/I2: flexibility to meet the dynamics of the organisational and legal changes and
-- compiles: True · rejects_bad_example: True · checked: True

structure Config where
  threshold : Nat
  limit     : Nat
  deriving DecidableEq, Repr

structure Input where
  config : Config
  deriving DecidableEq, Repr

structure Output where
  config : Config
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.config.limit
  post := fun i o => o.config.threshold = i.config.threshold ∧
                     o.config.limit = i.config.limit

example : Spec.pre { config := { threshold := 5, limit := 10 } } ∧
          Spec.post { config := { threshold := 5, limit := 10 } }
                    { config := { threshold := 5, limit := 10 } } := by
  unfold Spec; decide
