import ContractForge
open ContractForge

-- 3.4.3/S1: Customers will be able to confirm the order after checkout.

-- L0 spec

structure Cart where
  items : List String
  deriving DecidableEq, Repr

structure Customer where
  name : String
  email : String
  deriving DecidableEq, Repr

structure Input where
  cart : Cart
  customer : Customer
  deriving DecidableEq, Repr

structure Output where
  orderConfirmed : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cart.items.Nodup
  post := fun i o => (o.orderConfirmed = true ↔ i.customer.name ≠ "" ∧ i.customer.email ≠ "") ∧
                     (o.orderConfirmed = false → o.message = "Order confirmation failed. Please check your details.")

example : Spec.pre { cart := { items := ["item1", "item2"] }, customer := { name := "John Doe", email := "johndoe@example.com" } } ∧
          Spec.post { cart := { items := ["item1", "item2"] }, customer := { name := "John Doe", email := "johndoe@example.com" } }
                    { orderConfirmed := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { orderConfirmed := decide (x.customer.name ≠ "" ∧ x.customer.email ≠ ""),
    message := if x.customer.name = "" ∨ x.customer.email = "" then "Order confirmation failed. Please check your details." else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
