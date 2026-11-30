import ContractForge
open ContractForge

-- Design Constraints/I4#8: The system should not allow the user to create a User Group and Individual User with existing names
-- compiles: True · rejects_bad_example: True · checked: True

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
