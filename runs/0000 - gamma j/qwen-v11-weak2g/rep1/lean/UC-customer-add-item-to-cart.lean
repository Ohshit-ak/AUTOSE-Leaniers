import ContractForge
open ContractForge

-- UC-customer-add-item-to-cart: Add Item To Cart: Customer adds item(s) in the cart
-- compiles: True · rejects_bad_example: None · checked: True

structure CartItem where
  name   : String
  price  : Nat
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  signedIn : Bool
  items    : List CartItem
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  items    : List CartItem
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = i.signedIn ∧
                     o.items.length = i.items.length ∧
                     (∀ it ∈ o.items, it ∈ i.items) ∧
                     o.cookie ≠ ""

example : Spec.pre { signedIn := true, items := [{ name := "book", price := 10, quantity := 1 }] } ∧
          Spec.post { signedIn := true, items := [{ name := "book", price := 10, quantity := 1 }] }
                     { signedIn := true, items := [{ name := "book", price := 10, quantity := 1 }], cookie := "cartDetails" } := by
  unfold Spec; decide
