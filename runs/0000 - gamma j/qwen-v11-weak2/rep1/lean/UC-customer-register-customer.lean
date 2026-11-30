import ContractForge
open ContractForge

-- UC-customer-register-customer: Register Customer: Register a new customer account with the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Customer where
  name   : String
  email  : String
  deriving DecidableEq, Repr

structure Input where
  name   : String
  email  : String
  deriving DecidableEq, Repr

structure Output where
  name   : String
  email  : String
  cookie : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.email ≠ ""
  post := fun i o => o.name = i.name ∧ o.email = i.email ∧
                     o.cookie ≠ i.name ∧
                     (o.cookie = "newcookie" ↔ o.name = i.name ∧ o.email = i.email)

example : Spec.pre { name := "John Doe", email := "johndoe@example.com" } ∧
          Spec.post { name := "John Doe", email := "johndoe@example.com" }
                    { name := "John Doe", email := "johndoe@example.com", cookie := "newcookie" } := by
  unfold Spec; decide
