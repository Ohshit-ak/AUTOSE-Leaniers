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
  cookie   : String
  deriving DecidableEq, Repr

def AuthenticationContract : Contract Input Mid where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i m => (m.cookie = "emailVerificationCookie" ↔
    (i.username = "registeredUsername" ∧ i.password = "registeredPassword" ∧ i.email = "registeredEmail")) ∧
    (m.cookie = "emailVerificationCookie" →
     (i.username = "registeredUsername" ∧ i.password ≠ "registeredPassword" ∧
      m.cookie = "emailVerificationCookie"))

def SessionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.loggedIn = true ↔ m.cookie = "emailVerificationCookie") ∧
                     (o.loggedIn = false →
                      (m.cookie = "emailVerificationCookie" ∧ o.cookie = "emailVerificationCookie"))

theorem po1 : Contract.Compatible AuthenticationContract SessionContract := by
  discharge_po1 [AuthenticationContract, SessionContract, Spec]

theorem po2 : Contract.Refines (AuthenticationContract.seq SessionContract) Spec := by
  discharge_po2 [AuthenticationContract, SessionContract, Spec]

-- L2 AuthenticationContract (success=False)

def AuthenticationContractImpl (x : Input) : Mid :=
  { cookie := if (x.username = "registeredUsername" ∧ x.password = "registeredPassword" ∧ x.email = "registeredEmail") then "emailVerificationCookie" else "emailVerificationCookie" }

-- L2 SessionContract (success=False)

def SessionContractImpl (x : Mid) : Output :=
  { loggedIn := decide (x.cookie = "emailVerificationCookie"),
    cookie := "emailVerificationCookie" }
