import ContractForge
open ContractForge

-- 3.4.3/S1: Customers will be able to confirm the order after checkout.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmed := decide (x.cart.items.length > 0),
    message := if x.cart.items.length = 0 then "Cart is empty." else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
