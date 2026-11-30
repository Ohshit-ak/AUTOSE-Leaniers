import ContractForge
open ContractForge

-- 3.3.3/S1: Customers will also be able to add products into the shopping cart.
-- compiles: True · rejects_bad_example: True · checked: True

structure Product where
  name : String
  price : Nat
  deriving DecidableEq, Repr

structure Cart where
  items : List Product
  deriving DecidableEq, Repr

structure Input where
  cart : Cart
  productToAdd : Product
  deriving DecidableEq, Repr

structure Output where
  cart : Cart
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.cart.items = i.cart.items ++ [i.productToAdd]

example : Spec.pre { cart := { items := [] }, productToAdd := { name := "Book", price := 10 } } ∧
          Spec.post { cart := { items := [] }, productToAdd := { name := "Book", price := 10 } }
                    { cart := { items := [{ name := "Book", price := 10 }] } } := by
  unfold Spec; decide
