import ContractForge
open ContractForge

-- UC-customer-register-customer: Register Customer: Register a new customer account with the system.
-- compiles: True · rejects_bad_example: True · checked: True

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
