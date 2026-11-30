import ContractForge
open ContractForge

-- 2.2.4/S1: The product must record the score (time and number of counts) of a play associated with the name of a user.

-- L0 spec

structure Play where
  name  : String
  time  : Nat
  counts: Nat
  deriving DecidableEq, Repr

structure Input where
  user   : String
  plays  : List Play
  deriving DecidableEq, Repr

structure Output where
  user   : String
  play   : Play
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ ""
  post := fun i o => o.user = i.user ∧
                     (o.play.time > 0 ∧ o.play.counts > 0) ∧
                     ∃ p ∈ i.plays, p.name = o.play.name ∧
                     o.play.time = p.time ∧
                     o.play.counts = p.counts

example : Spec.pre { user := "alice", plays := [{ name := "game1", time := 100, counts := 50 }] } ∧
          Spec.post { user := "alice", plays := [{ name := "game1", time := 100, counts := 50 }] }
                     { user := "alice", play := { name := "game1", time := 100, counts := 50 } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { user := x.user,
    play := x.plays.find? fun p => p.name = x.user ∧ p.time > 0 ∧ p.counts > 0
      |>.get_or_else { name := "", time := 0, counts := 0 } }
