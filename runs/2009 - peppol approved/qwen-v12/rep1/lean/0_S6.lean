import ContractForge
open ContractForge

-- 0/S6: First of all, D2.1 will be updated and improved in the following respects:
-- compiles: True · rejects_bad_example: True · checked: True

structure Item where
  name   : String
  price  : Nat
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  items : List Item
  deriving DecidableEq, Repr

structure Output where
  items : List Item
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.items.length = i.items.length ∧
                     (∀ it ∈ o.items, it.rating ≥ 5 → it.rating = 5) ∧
                     (∀ it ∈ o.items, it.price ≤ 100 → it.price = 100)

example : Spec.pre { items := [] } ∧ Spec.post { items := [] } { items := [] } := by
  unfold Spec; decide
