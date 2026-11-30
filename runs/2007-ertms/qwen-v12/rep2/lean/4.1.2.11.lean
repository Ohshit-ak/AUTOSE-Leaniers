import ContractForge
open ContractForge

-- 4.1.2.11: Stored train data shall be offered to the driver to be confirmed when Data Entry starts.
-- compiles: True · rejects_bad_example: None · checked: True

structure Train where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Driver where
  confirmed : List Train
  pending   : List Train
  deriving DecidableEq, Repr

structure Input where
  trains : List Train
  deriving DecidableEq, Repr

structure Output where
  confirmed : List Train
  pending   : List Train
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trains.Nodup
  post := fun i o => o.confirmed = [] ∧
                     o.pending = i.trains

example : Spec.pre { trains := [{ id := 1, name := "Train A" }, { id := 2, name := "Train B" }] } ∧
          Spec.post { trains := [{ id := 1, name := "Train A" }, { id := 2, name := "Train B" }] }
                    { confirmed := [], pending := [{ id := 1, name := "Train A" }, { id := 2, name := "Train B" }] } := by
  unfold Spec; decide
