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
  user  : String
  plays : List Play
  deriving DecidableEq, Repr

structure Output where
  user  : String
  play  : Play
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ "" ∧ i.plays.Nodup
  post := fun i o => o.user = i.user ∧
                     ∃ p ∈ i.plays, p.name = o.play.name ∧
                     p.score = o.play.score ∧
                     p.time = o.play.time

example : Spec.pre { user := "alice", plays := [{ name := "level1", score := 10, time := 50 }] } ∧
          Spec.post { user := "alice", plays := [{ name := "level1", score := 10, time := 50 }] }
                    { user := "alice", play := { name := "level1", score := 10, time := 50 } } := by
  unfold Spec; decide
