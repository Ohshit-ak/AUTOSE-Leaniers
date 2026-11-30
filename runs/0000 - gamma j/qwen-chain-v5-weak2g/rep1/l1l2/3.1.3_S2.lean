import ContractForge
open ContractForge

-- 3.1.3/S2: Customers will be able to register, log in, and log out of their accounts.

-- L0 spec

structure Account where
  username : String
  password : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  action   : String
  accounts : List Account
  deriving DecidableEq, Repr

structure Output where
  logged : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ ""
  post := fun i o => (o.logged = true ↔
    (i.action = "register" ∧ ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password) ∨
    (i.action = "login" ∧ ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password)) ∧
    (o.logged = false → o.message = "Invalid username or password.")

example : Spec.pre { username := "john", password := "pass123", action := "login", accounts := [{ username := "john", password := "pass123" }] } ∧ Spec.post { username := "john", password := "pass123", action := "login", accounts := [{ username := "john", password := "pass123" }] } { logged := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  logged : Bool
  message : String
  deriving DecidableEq, Repr

def AuthCheckContract : Contract Input Mid where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ ""
  post := fun i m => m.logged = true ↔
    (i.action = "register" ∧ ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password) ∨
    (i.action = "login" ∧ ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password)

def MessageContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => o.logged = m.logged ∧ o.message = m.message ∧
                     (o.logged = false → o.message = "Invalid username or password.")



theorem po1 : Contract.Compatible AuthCheckContract MessageContract := by
  discharge_po1 [AuthCheckContract, MessageContract, Spec]

theorem po2 : Contract.Refines (AuthCheckContract.seq MessageContract) Spec := by
  discharge_po2 [AuthCheckContract, MessageContract, Spec]

-- L2 AuthCheckContract (success=True)

def AuthCheckContractImpl (x : Input) : Mid :=
  { logged := decide ((x.action = "register" ∧ ∃ a ∈ x.accounts, a.username = x.username ∧ a.password = x.password) ∨
    (x.action = "login" ∧ ∃ a ∈ x.accounts, a.username = x.username ∧ a.password = x.password)),
    message := "" }

theorem AuthCheckContractImpl_ok : AuthCheckContract.Satisfies AuthCheckContractImpl := by
  discharge_po3 [AuthCheckContract, AuthCheckContractImpl]

-- L2 MessageContract (success=False)

def MessageContractImpl (x : Mid) : Output :=
  { logged := x.logged,
    message := if x.logged then x.message else "Invalid username or password." }
