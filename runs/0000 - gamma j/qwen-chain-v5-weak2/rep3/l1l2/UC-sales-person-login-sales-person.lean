import ContractForge
open ContractForge

-- UC-sales-person-login-sales-person: Login Sales Person: Login to an account with the system.

-- L0 spec

structure Input where
  username : String
  password : String
  email    : String
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i o => (o.loggedIn = true ↔
    (i.username = "registeredUsername" ∧ i.password = "registeredPassword" ∧
     i.email = "registeredEmail")) ∧
    (o.loggedIn = false →
     (i.username = "registeredUsername" ∧ i.password ≠ "registeredPassword" ∧
      o.cookie = "emailVerificationCookie"))

example : Spec.pre { username := "registeredUsername", password := "registeredPassword", email := "registeredEmail" } ∧
          Spec.post { username := "registeredUsername", password := "registeredPassword", email := "registeredEmail" }
                    { loggedIn := true, cookie := "systemGeneratedCookie" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  loggedIn : Bool
  cookie   : String
  deriving DecidableEq, Repr

def AuthenticationContract : Contract Input Mid where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i m => (m.loggedIn = true ↔
    (i.username = "registeredUsername" ∧ i.password = "registeredPassword" ∧
     i.email = "registeredEmail")) ∧
    (m.loggedIn = false →
     (i.username = "registeredUsername" ∧ i.password ≠ "registeredPassword"))

def CookieGenerationContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.loggedIn = m.loggedIn) ∧ (o.cookie = "emailVerificationCookie" ↔ m.loggedIn = false)

theorem po1 : Contract.Compatible AuthenticationContract CookieGenerationContract := by
  discharge_po1 [AuthenticationContract, CookieGenerationContract, Spec]

theorem po2 : Contract.Refines (AuthenticationContract.seq CookieGenerationContract) Spec := by
  discharge_po2 [AuthenticationContract, CookieGenerationContract, Spec]

-- L2 AuthenticationContract (success=False)

def AuthenticationContractImpl (x : Input) : Mid :=
  { loggedIn := decide ((x.username = "registeredUsername" ∧ x.password = "registeredPassword" ∧
     x.email = "registeredEmail")),
    cookie := "" }

-- L2 CookieGenerationContract (success=True)

def CookieGenerationContractImpl (x : Mid) : Output :=
  { loggedIn := x.loggedIn,
    cookie := if x.loggedIn = false then "emailVerificationCookie" else "systemGeneratedCookie" }

theorem CookieGenerationContractImpl_ok : CookieGenerationContract.Satisfies CookieGenerationContractImpl := by
  discharge_po3 [CookieGenerationContract, CookieGenerationContractImpl]
