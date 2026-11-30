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
  cookie : String
  username : String
  password : String
  deriving DecidableEq, Repr

def AuthenticationContract : Contract Input Mid where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i m => (m.cookie = "emailVerificationCookie" ↔
    (i.username = "registeredUsername" ∧ i.password ≠ "registeredPassword")) ∧
    m.username = i.username ∧ m.password = i.password

def SessionManagementContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => (o.loggedIn = true ↔
    (m.username = "registeredUsername" ∧ m.password = "registeredPassword" ∧
     m.cookie = "emailVerificationCookie")) ∧
    (o.loggedIn = false →
     (m.username = "registeredUsername" ∧ m.password ≠ "registeredPassword" ∧
      o.cookie = "emailVerificationCookie"))



theorem po1 : Contract.Compatible AuthenticationContract SessionManagementContract := by
  discharge_po1 [AuthenticationContract, SessionManagementContract, Spec]

theorem po2 : Contract.Refines (AuthenticationContract.seq SessionManagementContract) Spec := by
  discharge_po2 [AuthenticationContract, SessionManagementContract, Spec]

-- L2 AuthenticationContract (success=True)

def AuthenticationContractImpl (x : Input) : Mid :=
  { cookie := if (x.username = "registeredUsername" ∧ x.password ≠ "registeredPassword") then "emailVerificationCookie" else "invalidCookie",
    username := x.username,
    password := x.password }

theorem AuthenticationContractImpl_ok : AuthenticationContract.Satisfies AuthenticationContractImpl := by
  discharge_po3 [AuthenticationContract, AuthenticationContractImpl]

-- L2 SessionManagementContract (success=False)

def SessionManagementContractImpl (x : Mid) : Output :=
  { loggedIn := decide ((x.username = "registeredUsername" ∧ x.password = "registeredPassword" ∧
     x.cookie = "emailVerificationCookie")),
    cookie := if (x.username = "registeredUsername" ∧ x.password = "registeredPassword" ∧
                  x.cookie = "emailVerificationCookie") then "emailVerificationCookie" else "emailVerificationCookie" }
