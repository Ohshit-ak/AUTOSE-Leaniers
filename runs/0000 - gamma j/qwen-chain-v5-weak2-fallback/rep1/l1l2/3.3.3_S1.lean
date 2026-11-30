import ContractForge
open ContractForge

-- 3.3.3/S1: Customers will also be able to add products into the shopping cart.

-- L0 spec

structure Product where
  name   : String
  price  : Nat
  deriving DecidableEq, Repr

structure Input where
  cart    : List Product
  product : Product
  deriving DecidableEq, Repr

structure Output where
  cart    : List Product
  added   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.added = true ↔ ∃ p ∈ i.cart, p.name = i.product.name) ∧
                     (o.added = true → o.cart.length = i.cart.length + 1) ∧
                     (o.added = false → o.cart = i.cart)

example : Spec.pre { cart := [], product := { name := "Test Product", price := 10 } } ∧ Spec.post { cart := [], product := { name := "Test Product", price := 10 } } { cart := [], added := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { cart := x.cart ++ if decide (∃ p ∈ x.cart, p.name = x.product.name) then [x.product] else [],
    added := decide (∃ p ∈ x.cart, p.name = x.product.name) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
