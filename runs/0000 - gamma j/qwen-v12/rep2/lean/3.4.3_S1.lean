import ContractForge
open ContractForge

-- 3.4.3/S1: Customers will be able to confirm the order after checkout.
-- compiles: True · rejects_bad_example: True · checked: True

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
