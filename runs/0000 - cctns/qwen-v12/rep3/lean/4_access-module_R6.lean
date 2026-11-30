import ContractForge
open ContractForge

-- 4/access-module/R6: The System must allow changes to security attributes for groups or users (such as access rights, security level, privileges, password allocation and management) to be made only by super-user.
-- compiles: True · rejects_bad_example: None · checked: True

structure SecurityAttribute where
  accessRights  : Nat
  securityLevel : Nat
  privileges    : Nat
  password      : String
  deriving DecidableEq, Repr

structure Input where
  superUser   : Bool
  attributes  : Option SecurityAttribute
  deriving DecidableEq, Repr

structure Output where
  attributes  : Option SecurityAttribute
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.superUser
  post := fun i o => (o.attributes = i.attributes ↔
    i.attributes.isNone ∨
    (i.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).accessRights = 0 ∧
    (i.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).securityLevel = 0 ∧
    (i.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).privileges = 0 ∧
    (i.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).password = "")

example : Spec.pre { superUser := true, attributes := some { accessRights := 0, securityLevel := 0, privileges := 0, password := "" } } ∧
          Spec.post { superUser := true, attributes := some { accessRights := 0, securityLevel := 0, privileges := 0, password := "" } }
                    { attributes := some { accessRights := 0, securityLevel := 0, privileges := 0, password := "" } } := by
  unfold Spec; decide
