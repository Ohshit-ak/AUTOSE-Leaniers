import ContractForge
open ContractForge

-- UC-customer-edit-customer-details: Edit Customer Details: Edit the customer account details.
-- compiles: True · rejects_bad_example: True · checked: True

structure Account where
  username : String
  email    : String
  phone    : String
  deriving DecidableEq, Repr

structure Input where
  signedIn : Bool
  changes  : Account
  account  : Account
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  account  : Account
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = i.signedIn ∧
                     (o.account.username = i.changes.username ↔ i.changes.username ≠ i.account.username) ∧
                     (o.account.email = i.changes.email ↔ i.changes.email ≠ i.account.email) ∧
                     (o.account.phone = i.changes.phone ↔ i.changes.phone ≠ i.account.phone)

example : Spec.pre { signedIn := true, changes := { username := "newuser", email := "newemail@example.com", phone := "1234567890" }, account := { username := "olduser", email := "oldemail@example.com", phone := "0987654321" } } ∧
          Spec.post { signedIn := true, changes := { username := "newuser", email := "newemail@example.com", phone := "1234567890" }, account := { username := "olduser", email := "oldemail@example.com", phone := "0987654321" } }
                    { signedIn := true, account := { username := "newuser", email := "newemail@example.com", phone := "1234567890" } } := by
  unfold Spec; decide
