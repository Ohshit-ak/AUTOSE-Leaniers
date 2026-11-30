import ContractForge
open ContractForge

-- UC-administrator-login-administrator: Login Administrator: Login to an Administrator account with the system.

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
    i.username = "admin" ∧ i.password = "admin" ∧ i.email = "admin@example.com") ∧
    (o.loggedIn = false →
      (i.username = "admin" ∧ i.password ≠ "admin" ∧ i.email = "admin@example.com" →
        o.cookie = "reset_email_sent" ∧ o.loggedIn = false) ∧
      (i.username = "admin" ∧ i.password = "admin" ∧ i.email ≠ "admin@example.com" →
        o.cookie = "email_mismatch" ∧ o.loggedIn = false))

example : Spec.pre { username := "admin", password := "admin", email := "admin@example.com" } ∧ Spec.post { username := "admin", password := "admin", email := "admin@example.com" } { loggedIn := true, cookie := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  cookie : String
  username : String
  password : String
  email : String
  deriving DecidableEq, Repr

def CheckCredentialsContract : Contract Input Mid where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i m => (m.cookie = "reset_email_sent" ↔
    (i.username = "admin" ∧ i.password = "admin" ∧ i.email = "admin@example.com")) ∧
    (m.cookie = "email_mismatch" ↔
    (i.username = "admin" ∧ i.password = "admin" ∧ i.email ≠ "admin@example.com")) ∧
    m.username = i.username ∧ m.password = i.password ∧ m.email = i.email

def GenerateOutputContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => (o.loggedIn = true ↔
    m.cookie = "reset_email_sent" ∧
    (m.username = "admin" ∧ m.password = "admin" ∧ m.email = "admin@example.com")) ∧
    (o.loggedIn = false →
      (m.username = "admin" ∧ m.password ≠ "admin" ∧ m.email = "admin@example.com" →
        o.cookie = "reset_email_sent" ∧ o.loggedIn = false) ∧
      (m.username = "admin" ∧ m.password = "admin" ∧ m.email ≠ "admin@example.com" →
        o.cookie = "email_mismatch" ∧ o.loggedIn = false))



theorem po1 : Contract.Compatible CheckCredentialsContract GenerateOutputContract := by
  discharge_po1 [CheckCredentialsContract, GenerateOutputContract, Spec]

theorem po2 : Contract.Refines (CheckCredentialsContract.seq GenerateOutputContract) Spec := by
  discharge_po2 [CheckCredentialsContract, GenerateOutputContract, Spec]

-- L2 CheckCredentialsContract (success=True)

def CheckCredentialsContractImpl (x : Input) : Mid :=
  { cookie := if (x.username = "admin" ∧ x.password = "admin" ∧ x.email = "admin@example.com") then "reset_email_sent" else if (x.username = "admin" ∧ x.password = "admin" ∧ x.email ≠ "admin@example.com") then "email_mismatch" else "",
    username := x.username,
    password := x.password,
    email := x.email }

theorem CheckCredentialsContractImpl_ok : CheckCredentialsContract.Satisfies CheckCredentialsContractImpl := by
  discharge_po3 [CheckCredentialsContract, CheckCredentialsContractImpl]

-- L2 GenerateOutputContract (success=False)

def GenerateOutputContractImpl (x : Mid) : Output :=
  { loggedIn := decide (x.cookie = "reset_email_sent" ∧
    (x.username = "admin" ∧ x.password = "admin" ∧ x.email = "admin@example.com")),
    cookie := if x.cookie = "reset_email_sent" then
      if x.username = "admin" ∧ x.password = "admin" ∧ x.email = "admin@example.com" then "reset_email_sent"
      else "reset_email_sent"
    else
      if x.username = "admin" ∧ x.password ≠ "admin" ∧ x.email = "admin@example.com" then "reset_email_sent"
      else if x.username = "admin" ∧ x.password = "admin" ∧ x.email ≠ "admin@example.com" then "email_mismatch"
      else x.cookie }
