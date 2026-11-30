import ContractForge
open ContractForge

-- 3.4.3/S2: If the order is incorrect, the customer will be able to revise and update their order.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  items : List String
  quantity : Nat
  deriving DecidableEq, Repr

structure Output where
  items : List String
  quantity : Nat
  revised : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.quantity > 0
  post := fun i o => o.revised = true ↔
    (∃ item ∈ i.items, item.length > 10) ∧
    o.quantity = i.quantity ∧
    o.items.length = i.items.length ∧
    ∀ i j, i < j →
      (o.items[i] = i.items[i] ∧ o.items[j] = i.items[j]) ∨
      (o.items[i].length < 10 ∧ o.items[j].length < 10)

example : Spec.pre { items := ["apple", "banana", "cherry"], quantity := 3 } ∧
          Spec.post { items := ["apple", "banana", "cherry"], quantity := 3 }
                    { revised := true, items := ["apple", "banana", "cherry"], quantity := 3 } := by
  unfold Spec; decide
