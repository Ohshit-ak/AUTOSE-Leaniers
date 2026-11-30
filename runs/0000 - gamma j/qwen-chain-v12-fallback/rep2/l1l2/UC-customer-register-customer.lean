import ContractForge
open ContractForge

-- UC-customer-register-customer: Register Customer: Register a new customer account with the system.

-- L0 spec

structure Input where
  name    : String
  email   : String
  cookie  : Option String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  account    : String
  cookie     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.email ≠ ""
  post := fun i o => o.registered = true ∧
                     (o.cookie = "" → false) ∧
                     (o.cookie ≠ "" → o.account ≠ "" ∧
                      o.account.length = 16 ∧
                      o.cookie.length = 32)

example : Spec.pre { name := "Alice", email := "alice@example.com", cookie := none } ∧ Spec.post { name := "Alice", email := "alice@example.com", cookie := none } { registered := true, account := "1234567890abcdef", cookie := "a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  account : String
  deriving DecidableEq, Repr

def RegistrationContract : Contract Input Mid where
  pre  := fun i => i.name ≠ "" ∧ i.email ≠ ""
  post := fun i m => m.account ≠ "" ∧ m.account.length = 16

def CookieContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.registered = true ∧
                     (o.cookie = "" → false) ∧
                     (o.cookie ≠ "" → o.account = m.account ∧
                      o.cookie.length = 32)

theorem po1 : Contract.Compatible RegistrationContract CookieContract := by
  discharge_po1 [RegistrationContract, CookieContract, Spec]

theorem po2 : Contract.Refines (RegistrationContract.seq CookieContract) Spec := by
  discharge_po2 [RegistrationContract, CookieContract, Spec]

-- L2 RegistrationContract (success=True)

def RegistrationContractImpl (x : Input) : Mid :=
  { account := "1234567890abcdef" }

theorem RegistrationContractImpl_ok : RegistrationContract.Satisfies RegistrationContractImpl := by
  discharge_po3 [RegistrationContract, RegistrationContractImpl]

-- L2 CookieContract (success=False)

def CookieContractImpl (x : Mid) : Output :=
  { registered := true,
    account := x.account,
    cookie := "" → false }
