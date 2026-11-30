import ContractForge
open ContractForge

-- UC-customer-add-item-to-cart: Add Item To Cart: Customer adds item(s) in the cart
-- compiles: True · rejects_bad_example: None · checked: True

structure CartItem where
  name : String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  signedIn : Bool
  itemsToAdd : List CartItem
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  itemsInCart : List CartItem
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = i.signedIn ∧
                     (List.Perm i.itemsToAdd o.itemsInCart)

example : Spec.pre { signedIn := true, itemsToAdd := [{ name := "book", quantity := 1 }] } ∧
          Spec.post { signedIn := true, itemsToAdd := [{ name := "book", quantity := 1 }] }
                    { signedIn := true, itemsInCart := [{ name := "book", quantity := 1 }] } := by
  unfold Spec; decide
