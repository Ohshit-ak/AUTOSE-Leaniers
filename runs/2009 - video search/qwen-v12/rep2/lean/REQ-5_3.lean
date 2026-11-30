import ContractForge
open ContractForge

-- REQ-5#3: Sorting results should take less than 0.1 seconds.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  items : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items.length > 0
  post := fun i o => 
    (∀ it ∈ o.results, it ∈ i.items) ∧
    (o.results.length = i.items.length) ∧
    o.elapsedMicros < 100000

example : Spec.pre { items := ["apple", "banana", "cherry"] } ∧
          Spec.post { items := ["apple", "banana", "cherry"] }
                     { results := ["apple", "banana", "cherry"], elapsedMicros := 50000 } := by
  unfold Spec; decide
