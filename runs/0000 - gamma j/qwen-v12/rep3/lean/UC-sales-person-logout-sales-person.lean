import ContractForge
open ContractForge

-- UC-sales-person-logout-sales-person: Logout Sales Person: Logout the Sales Person account on the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Session where
  salesPerson : Bool
  deriving DecidableEq, Repr

structure Input where
  loggedIn  : Bool
  cookie    : String
  salesPerson : Bool
  deriving DecidableEq, Repr

structure Output where
  loggedOut : Bool
  cookie    : String
  salesPerson : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.loggedIn = true ∧ i.salesPerson = true
  post := fun i o => o.loggedOut = true ∧ o.salesPerson = i.salesPerson ∧ o.cookie = i.cookie

example : Spec.pre { loggedIn := true, cookie := "abc123", salesPerson := true } ∧
          Spec.post { loggedIn := true, cookie := "abc123", salesPerson := true }
                    { loggedOut := true, cookie := "abc123", salesPerson := true } := by
  unfold Spec; decide
