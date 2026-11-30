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
  cookie  : String
  deriving DecidableEq, Repr

def RegistrationContract : Contract Input Mid where
  pre  := fun i => i.name ≠ "" ∧ i.email ≠ ""
  post := fun i m => m.account ≠ "" ∧
                     m.account.length = 16 ∧
                     m.cookie = ""

def CookieAssignmentContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.registered = true ∧
                     o.cookie = m.cookie ∧
                     (o.cookie = "" → false) ∧
                     (o.cookie ≠ "" → o.account = m.account)

theorem po1 : Contract.Compatible RegistrationContract CookieAssignmentContract := by
  discharge_po1 [RegistrationContract, CookieAssignmentContract, Spec]

theorem po2 : Contract.Refines (RegistrationContract.seq CookieAssignmentContract) Spec := by
  discharge_po2 [RegistrationContract, CookieAssignmentContract, Spec]

-- L2 RegistrationContract (success=False)

def RegistrationContractImpl (x : Input) : Mid :=
  { account := x.name, 
    cookie := "" }

-- L2 CookieAssignmentContract (success=False)

def CookieAssignmentContractImpl (x : Mid) : Output :=
  { registered := true,
    account := x.account,
    cookie := x.cookie }
