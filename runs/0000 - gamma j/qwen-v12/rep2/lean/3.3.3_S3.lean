import ContractForge
open ContractForge

-- 3.3.3/S3: The customer will also be able to add to or remove products from the shopping cart prior to checkout and order confirmation.
-- compiles: False · rejects_bad_example: None · checked: False

structure Product where
  name : String
  price : Nat
  deriving DecidableEq, Repr

structure Cart where
  items : List Product
  deriving DecidableEq, Repr

structure Input where
  cart : Cart
  action : String
  product : Option Product
  quantity : Nat
  deriving DecidableEq, Repr

structure Output where
  cart : Cart
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action ∈ ["add", "remove"] ∧ i.quantity > 0
  post := fun i o =>
    (i.action = "add" ↔
      ∃ p ∈ i.cart.items, o.cart.items.contains p ∧
      o.cart.items.count p = i.cart.items.count p + 1 ∧
      o.cart.items.count p = i.quantity) ∧
    (i.action = "remove" ↔
      o.cart.items.length = i.cart.items.length - 1 ∧
      o.cart.items.Nodup ∧
      (∀ p ∈ i.cart.items, o.cart.items.contains p) ∧
      (∀ p ∈ i.cart.items, o.cart.items.count p = i.cart.items.count p - 1) ∧
      (∀ p ∈ i.cart.items, o.cart.items.count p > 0))

example : Spec.pre { cart := { items := [{ name := "book", price := 10 }]},
                     action := "add", product := some { name := "book", price := 10 },
                     quantity := 1 } ∧
          Spec.post { cart := { items := [{ name := "book", price := 10 }] },
                      action := "add", product := some { name := "book", price := 10 },
                      quantity := 1 }
                    { cart := { items := [{ name := "book", price := 10 }] } } := by
  unfold Spec; decide
