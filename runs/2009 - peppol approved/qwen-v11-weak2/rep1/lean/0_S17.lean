import ContractForge
open ContractForge

-- 0/S17: In reference to this, D2.2 will comprise a short overview of the updated state of practice and the relation to current more detailed results of WP2.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  overview : String
  deriving DecidableEq, Repr

structure Output where
  relatedToWP2 : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.overview ≠ ""
  post := fun i o =>
    o.relatedToWP2 = true

example : Spec.pre { overview := "Updated state of practice and relation to WP2" } ∧
          Spec.post { overview := "Updated state of practice and relation to WP2" }
                    { relatedToWP2 := true } := by
  unfold Spec; decide
