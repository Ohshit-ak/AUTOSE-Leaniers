import ContractForge
open ContractForge

-- 3.4.3/S2: If the order is incorrect, the customer will be able to revise and update their order.

-- L0 spec

structure Order where
  items : List String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  order : Order
  revised : Bool
  incorrect : Bool
  deriving DecidableEq, Repr

structure Output where
  order : Order
  revised : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.order.quantity > 0 ∧ i.incorrect
  post := fun i o => (o.revised = true ↔
    ∃ items ∈ i.order.items, items.length > 1000 ∨
    (o.order.quantity = i.order.quantity ∧
     o.order.items = i.order.items)) ∧
    (o.revised = false ↔
    i.incorrect ∧
    (o.order.quantity ≠ i.order.quantity ∨
     o.order.items ≠ i.order.items))

example : Spec.pre { order := { items := ["item1", "item2", "item3"], quantity := 5 },
                     revised := false, incorrect := true } ∧
          Spec.post { order := { items := ["item1", "item2", "item3"], quantity := 5 },
                      revised := false, incorrect := true }
                     { order := { items := ["item1", "item2", "item3"], quantity := 5 },
                       revised := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { order := x.order, revised := decide (∃ items ∈ x.order.items, items.length > 1000 ∨
                                          (x.order.quantity = x.order.quantity ∧
                                           x.order.items = x.order.items)) }
