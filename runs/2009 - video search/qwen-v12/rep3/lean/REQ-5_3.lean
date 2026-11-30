import ContractForge
open ContractForge

-- REQ-5#3: Sorting results should take less than 0.1 seconds.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  items : List String
  deriving DecidableEq, Repr

structure Output where
  sorted : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => List.Pairwise (fun a b => a ≤ b) o.sorted ∧
                     o.elapsedMicros < 100000

example : Spec.pre { items := ["banana", "apple", "cherry"] } ∧
          Spec.post { items := ["banana", "apple", "cherry"],
                      sorted := ["apple", "banana", "cherry"],
                      elapsedMicros := 90000 } := by
  unfold Spec; decide
