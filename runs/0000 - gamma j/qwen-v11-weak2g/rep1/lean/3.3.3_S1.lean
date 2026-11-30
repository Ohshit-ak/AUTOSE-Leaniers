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
  canAdd  : Bool
  deriving DecidableEq, Repr

structure Output where
  cart    : List Product
  added   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.added = true ↔ o.cart.length = i.cart.length + 1 ∧
    o.cart.contains i.product) ∧
    (o.added = false ↔
      (i.cart.length = o.cart.length ∧
      o.cart.all (fun p => p.name ≠ i.product.name) ∧
      i.canAdd = false))

example : Spec.pre { cart := [], product := { name := "apple", price := 100 }, canAdd := true } ∧
         Spec.post { cart := [], product := { name := "apple", price := 100 }, canAdd := true }
                   { cart := [{ name := "apple", price := 100 }], added := true } := by
  unfold Spec; decide

example : Spec.pre { cart := [], product := { name := "apple", price := 100 }, canAdd := false } ∧
         Spec.post { cart := [], product := { name := "apple", price := 100 }, canAdd := false }
                   { cart := [], added := false } := by
  unfold Spec; decide
