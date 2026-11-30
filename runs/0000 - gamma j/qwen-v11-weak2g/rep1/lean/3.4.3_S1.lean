import ContractForge
open ContractForge

-- 3.4.3/S1: Customers will be able to confirm the order after checkout.
-- compiles: True · rejects_bad_example: None · checked: True

structure Cart where
  items : List String
  deriving DecidableEq, Repr

structure Customer where
  name : String
  address : String
  deriving DecidableEq, Repr

structure Input where
  cart : Cart
  customer : Customer
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cart.items.Nodup
  post := fun i o => (o.confirmed = true ↔ i.cart.items.length > 0) ∧
                     (o.confirmed = false → o.message = "Cart is empty.")

example : Spec.pre { cart := { items := ["item1", "item2"] }, customer := { name := "John Doe", address := "123 Main St" } } ∧
          Spec.post { cart := { items := ["item1", "item2"] }, customer := { name := "John Doe", address := "123 Main St" } }
                    { confirmed := true, message := "" } := by
  unfold Spec; decide
