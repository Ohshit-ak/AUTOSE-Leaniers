import ContractForge
open ContractForge

-- Design Constraints/I4#8: The system should not allow the user to create a User Group and Individual User with existing names

-- L0 spec

structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure IndividualUser where
  name : String
  deriving DecidableEq, Repr

structure Input where
  userGroups : List UserGroup
  individualUsers : List IndividualUser
  newGroupName : String
  newUserName : String
  deriving DecidableEq, Repr

structure Output where
  userGroups : List UserGroup
  individualUsers : List IndividualUser
  newGroupName : String
  newUserName : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o =>
    (o.userGroups = i.userGroups ∧
     o.individualUsers = i.individualUsers ∧
     o.newGroupName = i.newGroupName ∧
     o.newUserName = i.newUserName) ↔
    (i.userGroups.all (·.name ≠ i.newGroupName) ∧
     i.individualUsers.all (·.name ≠ i.newUserName))

example : Spec.pre { userGroups := [], individualUsers := [], newGroupName := "Admin", newUserName := "user1" } ∧
          Spec.post { userGroups := [], individualUsers := [], newGroupName := "Admin", newUserName := "user1" }
                    { userGroups := [], individualUsers := [], newGroupName := "Admin", newUserName := "user1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { userGroups := x.userGroups.filter (·.name ≠ x.newGroupName),
    individualUsers := x.individualUsers.filter (·.name ≠ x.newUserName),
    newGroupName := x.newGroupName,
    newUserName := x.newUserName }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
