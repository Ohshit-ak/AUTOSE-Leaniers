import ContractForge
open ContractForge

-- 4/access-module/R6: The System must allow changes to security attributes for groups or users (such as access rights, security level, privileges, password allocation and management) to be made only by super-user.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { attributes := if x.attributes.isNone ∨
    (x.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).accessRights = 0 ∧
    (x.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).securityLevel = 0 ∧
    (x.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).privileges = 0 ∧
    (x.attributes.getD { accessRights := 0, securityLevel := 0, privileges := 0, password := "" }).password = "" then x.attributes else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
