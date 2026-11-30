import ContractForge
open ContractForge

-- CI-1: The WebOrder system shall send an e-mail confirmation to the customer that the items they ordered will be delivered to the shipping address along with tracking number.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentEmail := true,
    message := if x.customerEmail ≠ "" ∧ x.items.Nodup ∧ x.shippingAddr ≠ "" ∧ x.trackingNum ≠ "" then "Your order has been confirmed. Your items will be delivered to " ++ x.shippingAddr ++ " with tracking number " ++ x.trackingNum ++ "." else "There was an issue with your order. Please check your input and try again." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
