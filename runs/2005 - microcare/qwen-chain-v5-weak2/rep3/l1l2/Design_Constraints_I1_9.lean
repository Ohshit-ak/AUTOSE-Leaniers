import ContractForge
open ContractForge

-- Design Constraints/I1#9: The system admin only can able to create User Groups

-- L0 spec

structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure User where
  name : String
  groups : List UserGroup
  deriving DecidableEq, Repr

structure Admin where
  name : String
  groups : List UserGroup
  deriving DecidableEq, Repr

structure Input where
  admin : Admin
  name  : String
  groups : List UserGroup
  deriving DecidableEq, Repr

structure Output where
  created : Bool
  groups  : List UserGroup
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.admin.groups = [] -- The admin has no user groups
  post := fun i o => o.created = true ↔
    i.admin.name ≠ "" ∧
    i.name ≠ "" ∧
    i.groups.Nodup ∧
    o.groups = i.groups ∧
    o.created = (i.admin.name = i.name)

example : Spec.pre { admin := { name := "admin1", groups := [] }, name := "group1", groups := [{ name := "group1" }] } ∧ Spec.post { admin := { name := "admin1", groups := [] }, name := "group1", groups := [{ name := "group1" }] } { created := false, groups := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { created := x.admin.name = x.name, groups := x.groups }
