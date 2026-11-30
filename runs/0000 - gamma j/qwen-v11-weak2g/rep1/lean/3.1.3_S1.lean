import ContractForge
open ContractForge

-- 3.1.3/S1: Customers will be able to create accounts to store their customer profiles, configure contact information, view their purchase history, and confirm orders.
-- compiles: True · rejects_bad_example: True · checked: True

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
