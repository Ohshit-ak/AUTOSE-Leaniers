import ContractForge
open ContractForge

-- UC-administrator-logout-administrator: Logout Administrator: Logout the Administrator account on the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Session where
  cookie : String
  deriving DecidableEq, Repr

structure Input where
  loggedIn : Bool
  cookie   : String
  deriving DecidableEq, Repr

structure Output where
  loggedOut : Bool
  cookie    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.loggedIn = true
  post := fun i o => o.loggedOut = true ∧ o.cookie = i.cookie

example : Spec.pre { loggedIn := true, cookie := "abc123" } ∧
          Spec.post { loggedIn := true, cookie := "abc123" }
                    { loggedOut := true, cookie := "abc123" } := by
  unfold Spec; decide
