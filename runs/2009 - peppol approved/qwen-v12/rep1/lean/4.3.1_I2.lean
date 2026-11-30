import ContractForge
open ContractForge

-- 4.3.1/I2: flexibility to meet the dynamics of the organisational and legal changes and
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  changes : List String
  deriving DecidableEq, Repr

structure Output where
  adjusted : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.changes.length > 0
  post := fun i o => o.adjusted.length = i.changes.length ∧
                     o.adjusted = i.changes

example : Spec.pre { changes := ["change1", "change2", "change3"] } ∧
          Spec.post { changes := ["change1", "change2", "change3"] }
                    { adjusted := ["change1", "change2", "change3"] } := by
  unfold Spec; decide
