import ContractForge
open ContractForge

-- UC-administrator-add-user: Add User: Register a new customer, sales person, or administrator account with the system
-- compiles: True · rejects_bad_example: True · checked: True

structure Account where
  type    : String
  username : String
  password : String
  privileges : String
  deriving DecidableEq, Repr

structure Input where
  type    : String
  username : String
  password : String
  privileges : String
  deriving DecidableEq, Repr

structure Output where
  account : Account
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.type ∈ ["customer", "sales person", "administrator"] ∧
                   i.username ≠ "" ∧ i.password ≠ "" ∧ i.privileges ≠ ""
  post := fun i o => o.account.type = i.type ∧
                     o.account.username = i.username ∧
                     o.account.password = i.password ∧
                     o.account.privileges = i.privileges

example : Spec.pre { type := "customer", username := "john", password := "pass123", privileges := "read" } ∧
          Spec.post { type := "customer", username := "john", password := "pass123", privileges := "read" }
                    { account := { type := "customer", username := "john", password := "pass123", privileges := "read" } } := by
  unfold Spec; decide
