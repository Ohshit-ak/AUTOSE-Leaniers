import ContractForge
open ContractForge

-- UC-customer-add-item-to-cart: Add Item To Cart: Customer adds item(s) in the cart
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  signedIn : Bool
  items    : List String
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  items    : List String
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => (o.signedIn = i.signedIn) ∧
                     (o.items.length = i.items.length + o.items.count (· ∈ i.items)) ∧
                     (o.cookie ≠ "" →
                       (o.cookie = "cart-" ++ (o.items.map String.mk).join "," ∧
                        o.signedIn = i.signedIn))

example : Spec.pre { signedIn := true, items := ["item1", "item2"] } ∧
          Spec.post { signedIn := true, items := ["item1", "item2"], cookie := "cart-item1,item2" }
                    { signedIn := true, items := ["item1", "item2"], cookie := "cart-item1,item2" } := by
  unfold Spec; decide

example : Spec.pre { signedIn := true, items := ["item1", "item2"] } ∧
          Spec.post { signedIn := true, items := ["item1", "item2"], cookie := "cart-item1" }
                    { signedIn := true, items := ["item1", "item2"], cookie := "cart-item1" } := by
  unfold Spec; decide
