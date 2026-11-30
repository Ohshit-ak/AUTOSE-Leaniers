import ContractForge
open ContractForge

-- UC-administrator-add-user: Add User: Register a new customer, sales person, or administrator account with the system
-- compiles: True · rejects_bad_example: True · checked: True

structure User where
  username : String
  password : String
  role     : String
  privileges : List String
  deriving DecidableEq, Repr

structure Account where
  username : String
  privileges : List String
  deriving DecidableEq, Repr

structure Input where
  username   : String
  password   : String
  role       : String
  privileges : List String
  deriving DecidableEq, Repr

structure Output where
  account   : Account
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.role ∈ ["customer", "salesperson", "administrator"]
  post := fun i o => o.account.username = i.username ∧
                     o.account.privileges = i.privileges

example : Spec.pre { username := "newuser", password := "securepass", role := "customer", privileges := ["read"] } ∧
          Spec.post { username := "newuser", password := "securepass", role := "customer", privileges := ["read"] }
                    { account := { username := "newuser", privileges := ["read"] } } := by
  unfold Spec; decide
