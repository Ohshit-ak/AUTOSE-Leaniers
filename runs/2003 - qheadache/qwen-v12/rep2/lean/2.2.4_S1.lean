import ContractForge
open ContractForge

-- 2.2.4/S1: The product must record the score (time and number of counts) of a play associated with the name of a user.
-- compiles: True · rejects_bad_example: True · checked: True

structure Play where
  name   : String
  score  : Nat
  time   : Nat
  deriving DecidableEq, Repr

structure Input where
  plays : List Play
  user  : String
  deriving DecidableEq, Repr

structure Output where
  plays : List Play
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ ""
  post := fun i o => o.plays.length = i.plays.length ∧
                     (∀ p ∈ o.plays, p ∈ i.plays ∧ (p.name = i.user ∨
                     ∃ p' ∈ i.plays, p' = p ∧ p'.name = i.user ∧ p'.score + 1 = p.score ∧ p'.time + 1 = p.time))

example : Spec.pre { plays := [], user := "alice" } ∧ Spec.post { plays := [], user := "alice" } { plays := [] } := by
  unfold Spec; decide
