import ContractForge
open ContractForge

-- 4/access-module/R6: The System must allow changes to security attributes for groups or users (such as access rights, security level, privileges, password allocation and management) to be made only by super-user.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  user : String
  password : String
  isSuperUser : Bool
  deriving DecidableEq, Repr

structure Output where
  user : String
  password : String
  isSuperUser : Bool
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isSuperUser
  post := fun i o => o.success ↔
    (i.isSuperUser = true ∧
     (o.user = i.user ∧ o.password = i.password ∧ o.isSuperUser = i.isSuperUser))

example : Spec.pre { user := "admin", password := "pass", isSuperUser := true } ∧
          Spec.post { user := "admin", password := "pass", isSuperUser := true }
                    { user := "admin", password := "pass", isSuperUser := true, success := true } := by
  unfold Spec; decide
