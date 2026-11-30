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
  account  : Account
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  account  : Account
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = i.signedIn ∧
                     (o.account.username = i.account.username ∨
                      o.account.email = i.account.email ∨
                      o.account.phone = i.account.phone)

example : Spec.pre { signedIn := true, account := { username := "john", email := "john@example.com", phone := "1234567890" } } ∧
          Spec.post { signedIn := true, account := { username := "john", email := "john@example.com", phone := "1234567890" } }
                    { signedIn := true, account := { username := "john", email := "john@example.com", phone := "1234567890" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { signedIn := x.signedIn,
    account := { username := x.account.username, email := x.account.email, phone := x.account.phone } }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
