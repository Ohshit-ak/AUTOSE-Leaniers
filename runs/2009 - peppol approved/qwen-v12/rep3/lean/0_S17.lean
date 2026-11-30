import ContractForge
open ContractForge

-- 0/S17: In reference to this, D2.2 will comprise a short overview of the updated state of practice and the relation to current more detailed results of WP2.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  overview : String
  relation : String
  deriving DecidableEq, Repr

structure Output where
  overview : String
  relation : String
  deriving DecidableEq, Repr

-- IMPL: Short overview of the updated state of practice and relation to current more detailed results of WP2

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.overview ≠ "" ∧
                     o.relation ≠ "" ∧
                     o.overview ≠ i.overview ∧
                     o.relation ≠ i.relation

example : Spec.pre { overview := "Short overview of the updated state of practice.", relation := "Relation to current more detailed results of WP2." } ∧ Spec.post { overview := "Short overview of the updated state of practice.", relation := "Relation to current more detailed results of WP2." } { overview := "a", relation := "a" } := by
  unfold Spec; decide
