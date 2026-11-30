import ContractForge
open ContractForge

-- UC-customer-edit-customer-details: Edit Customer Details: Edit the customer account details.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { signedIn := x.signedIn,
    account := {
      username := if x.changes.username ≠ x.account.username then x.changes.username else x.account.username,
      email := if x.changes.email ≠ x.account.email then x.changes.email else x.account.email,
      phone := if x.changes.phone ≠ x.account.phone then x.changes.phone else x.account.phone } }
