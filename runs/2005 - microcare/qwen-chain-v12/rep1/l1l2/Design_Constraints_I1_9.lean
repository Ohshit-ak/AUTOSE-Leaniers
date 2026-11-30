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
  name  : String
  groups : List UserGroup
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.admin.name ≠ "" ∧ i.groups.length = 0
  post := fun i o => o.name = i.name ∧ o.groups = i.admin.groups

example : Spec.pre { admin := { name := "admin1", groups := [{ name := "group1" }] }, name := "newGroup", groups := [] } ∧ Spec.post { admin := { name := "admin1", groups := [{ name := "group1" }] }, name := "newGroup", groups := [] } { name := "newGroup", groups := [{ name := "group1" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { name := x.name,
    groups := x.admin.groups }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
