import ContractForge
open ContractForge

-- 3.3.3/S1: Customers will also be able to add products into the shopping cart.

-- L0 spec

structure Product where
  id   : Nat
  name : String
  price: Nat
  deriving DecidableEq, Repr

structure Cart where
  items : List Product
  deriving DecidableEq, Repr

structure Input where
  cart    : Cart
  product : Product
  deriving DecidableEq, Repr

structure Output where
  cart    : Cart
  added   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.added = true ↔ i.product ∉ i.cart.items) ∧
                     (o.added = true →
                      o.cart.items = i.cart.items ++ [i.product]) ∧
                     (o.added = false →
                      o.cart.items = i.cart.items)

example : Spec.pre { cart := { items := [] }, product := { id := 1, name := "Item1", price := 10 } } ∧
          Spec.post { cart := { items := [] }, product := { id := 1, name := "Item1", price := 10 } }
                     { added := true, cart := { items := [{ id := 1, name := "Item1", price := 10 }] } } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { cart := { items := if x.product ∉ x.cart.items then x.cart.items ++ [x.product] else x.cart.items },
    added := decide (x.product ∉ x.cart.items) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
