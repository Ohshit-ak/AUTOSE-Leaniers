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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  added   : Bool
  cart : Cart
  product : Product
  deriving DecidableEq, Repr

def AddProductContract : Contract Input Mid where
  pre  := fun i => true
  post := fun i m => (m.added = true ↔ i.product ∉ i.cart.items) ∧ m.cart = i.cart ∧ m.product = i.product

def UpdateCartContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => m.added = true → o.cart.items = m.cart.items ++ [m.product] ∧
                     m.added = false → o.cart.items = m.cart.items


