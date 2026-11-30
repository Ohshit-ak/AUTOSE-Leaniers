import ContractForge
open ContractForge

-- 4/access-module/R6: The System must allow changes to security attributes for groups or users (such as access rights, security level, privileges, password allocation and management) to be made only by super-user.
-- compiles: False · rejects_bad_example: None · checked: False

structure SecurityAttribute where
  accessRights : Nat
  securityLevel : Nat
  privileges : Nat
  passwordAllocated : Bool
  deriving DecidableEq, Repr

structure Input where
  superUser : Bool
  attribute : SecurityAttribute
  deriving DecidableEq, Repr

structure Output where
  attribute : SecurityAttribute
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.superUser
  post := fun i o => o.attribute = i.attribute

example : Spec.pre { superUser := true, attribute := { accessRights := 5, securityLevel := 3, privileges := 2, passwordAllocated := true } } ∧
          Spec.post { superUser := true, attribute := { accessRights := 5, securityLevel := 3, privileges := 2, passwordAllocated := true } }
                    { attribute := { accessRights := 5, securityLevel := 3, privileges := 2, passwordAllocated := true } } := by
  unfold Spec; decide
