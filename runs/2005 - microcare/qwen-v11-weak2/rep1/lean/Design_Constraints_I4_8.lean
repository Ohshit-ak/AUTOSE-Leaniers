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
  newUserGroup : UserGroup
  newIndividualUser : IndividualUser
  deriving DecidableEq, Repr

structure Output where
  createdUserGroup : Option UserGroup
  createdIndividualUser : Option IndividualUser
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o =>
    (o.createdUserGroup = none ↔ ∃ ug ∈ i.userGroups, ug.name = i.newUserGroup.name) ∧
    (o.createdIndividualUser = none ↔ ∃ u ∈ i.individualUsers, u.name = i.newIndividualUser.name)

example : Spec.pre { userGroups := [{ name := "Admin" }],
                     individualUsers := [{ name := "Alice" }],
                     newUserGroup := { name := "Admin" },
                     newIndividualUser := { name := "Alice" } } ∧
          Spec.post { userGroups := [{ name := "Admin" }],
                      individualUsers := [{ name := "Alice" }],
                      newUserGroup := { name := "Admin" },
                      newIndividualUser := { name := "Alice" } }
                    { createdUserGroup := none, createdIndividualUser := none } := by
  unfold Spec; decide
