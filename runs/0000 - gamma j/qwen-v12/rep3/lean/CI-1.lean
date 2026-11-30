import ContractForge
open ContractForge

-- CI-1: The WebOrder system shall send an e-mail confirmation to the customer that the items they ordered will be delivered to the shipping address along with tracking number.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  customerEmail : String
  items         : List String
  shippingAddr  : String
  trackingNum   : String
  deriving DecidableEq, Repr

structure Output where
  sentEmail : Bool
  message   : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the query, its source is switched on,
-- and it is not filtered out (rating 0 is never shown)
def Wanted (i : Input) (it : String) : Bool :=
  it ∈ i.items

def Spec : Contract Input Output where
  pre  := fun i => i.customerEmail ≠ "" ∧ i.items.Nodup ∧ i.shippingAddr ≠ "" ∧ i.trackingNum ≠ ""
  post := fun i o => o.sentEmail = true ∧
    (o.message = "Your order has been confirmed. Your items will be delivered to " ++ i.shippingAddr ++ " with tracking number " ++ i.trackingNum ++ "." ↔
      i.customerEmail ≠ "" ∧ i.items.Nodup ∧ i.shippingAddr ≠ "" ∧ i.trackingNum ≠ "")

example : Spec.pre { customerEmail := "customer@example.com", items := ["item1", "item2"], 
                     shippingAddr := "123 Main St, Anytown", trackingNum := "1234567890" } ∧
          Spec.post { customerEmail := "customer@example.com", items := ["item1", "item2"], 
                      shippingAddr := "123 Main St, Anytown", trackingNum := "1234567890" }
                    { sentEmail := true, message := "Your order has been confirmed. Your items will be delivered to 123 Main St, Anytown with tracking number 1234567890." } := by
  unfold Spec; decide
