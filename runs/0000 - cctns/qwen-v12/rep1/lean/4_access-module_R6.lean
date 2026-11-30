import ContractForge
open ContractForge

-- 4/access-module/R6: The System must allow changes to security attributes for groups or users (such as access rights, security level, privileges, password allocation and management) to be made only by super-user.
-- compiles: True · rejects_bad_example: None · checked: True

structure SecurityAttribute where
  name   : String
  value  : String
  deriving DecidableEq, Repr

structure Input where
  superUser : Bool
  attributes : List SecurityAttribute
  deriving DecidableEq, Repr

structure Output where
  attributes : List SecurityAttribute
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.superUser
  post := fun i o => o.attributes = i.attributes

example : Spec.pre { superUser := true, attributes := [{ name := "access", value := "read" }] } ∧
          Spec.post { superUser := true, attributes := [{ name := "access", value := "read" }] }
                     { attributes := [{ name := "access", value := "read" }] } := by
  unfold Spec; decide
