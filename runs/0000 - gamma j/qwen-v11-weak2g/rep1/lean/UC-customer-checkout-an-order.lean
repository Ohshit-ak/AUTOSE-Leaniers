import ContractForge
open ContractForge

-- UC-customer-checkout-an-order: Checkout An Order: Customer places and confirms an order for the checkout process.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  signedIn : Bool
  cart     : List String
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  cart     : List String
  order    : String
  emailSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true ∧ i.cart.Nodup
  post := fun i o => o.signedIn = i.signedIn ∧
                     o.cart = i.cart ∧
                     (o.emailSent = true ↔
                      ∃ order ∈ i.cart, order ≠ "" ∧
                      o.order = order ∧
                      List.Pairwise (fun a b => a ≤ b) o.cart)

example : Spec.pre { signedIn := true, cart := ["item1", "item2"] } ∧
          Spec.post { signedIn := true, cart := ["item1", "item2"],
                      order := "item1", emailSent := true } := by
  unfold Spec; decide
