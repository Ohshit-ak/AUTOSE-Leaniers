import ContractForge
open ContractForge

-- 3.1.3/S1: Customers will be able to create accounts to store their customer profiles, configure contact information, view their purchase history, and confirm orders.

-- L0 spec

structure CustomerProfile where
  name        : String
  email       : String
  phone       : String
  purchaseHistory : List String
  orderStatus : String
  deriving DecidableEq, Repr

structure Input where
  name        : String
  email       : String
  phone       : String
  purchaseHistory : List String
  orderStatus : String
  deriving DecidableEq, Repr

structure Output where
  profileCreated : Bool
  profile        : CustomerProfile
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.email ≠ "" ∧ i.phone ≠ ""
  post := fun i o => (o.profileCreated = true ↔
    i.name = o.profile.name ∧ i.email = o.profile.email ∧ i.phone = o.profile.phone) ∧
    (o.profile.purchaseHistory.length = i.purchaseHistory.length ∧
     o.profile.orderStatus = i.orderStatus) ∧
    o.profile.purchaseHistory.all (fun p => p ∈ i.purchaseHistory) ∧
    o.profile.orderStatus = i.orderStatus

example : Spec.pre { name := "Alice", email := "alice@example.com", phone := "1234567890",
                     purchaseHistory := ["item1", "item2"], orderStatus := "confirmed" } ∧
          Spec.post { name := "Alice", email := "alice@example.com", phone := "1234567890",
                      purchaseHistory := ["item1", "item2"], orderStatus := "confirmed" }
                    { profileCreated := true, profile := { name := "Alice", email := "alice@example.com",
                                                            phone := "1234567890", purchaseHistory := ["item1", "item2"],
                                                            orderStatus := "confirmed" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { profileCreated := true,
    profile := { name := x.name, email := x.email, phone := x.phone,
                 purchaseHistory := x.purchaseHistory, orderStatus := x.orderStatus } }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
