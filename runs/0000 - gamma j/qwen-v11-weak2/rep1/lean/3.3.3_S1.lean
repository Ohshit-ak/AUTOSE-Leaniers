import ContractForge
open ContractForge

-- 3.3.3/S1: Customers will also be able to add products into the shopping cart.
-- compiles: True · rejects_bad_example: True · checked: True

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
