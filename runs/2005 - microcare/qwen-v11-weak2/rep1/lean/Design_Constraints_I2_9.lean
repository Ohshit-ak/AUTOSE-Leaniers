import ContractForge
open ContractForge

-- Design Constraints/I2#9: The system should have the provision to create any number of individual user under any user group. Each Individual User should have the following information Group Name (Selecting from User Group) User Name Password Verify Password
-- compiles: True · rejects_bad_example: False · checked: False

structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure IndividualUser where
  groupName : String
  userName  : String
  password  : String
  verifyPassword : String
  deriving DecidableEq, Repr

structure Input where
  userGroups : List UserGroup
  individualUser : IndividualUser
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.individualUser.verifyPassword = i.individualUser.password
  post := fun i o =>
    (o.success = true ↔
      ∃ g ∈ i.userGroups, g.name = i.individualUser.groupName ∧
      i.individualUser.groupName ≠ "" ∧
      i.individualUser.userName ≠ "" ∧
      i.individualUser.password ≠ "" ∧
      i.individualUser.verifyPassword = i.individualUser.password) ∧
    (o.success = false → o.message = "Invalid user information")

example : Spec.pre { userGroups := [{ name := "Admin" }],
                     individualUser := { groupName := "Admin", userName := "user1", password := "pass1", verifyPassword := "pass1" } } ∧
          Spec.post { userGroups := [{ name := "Admin" }],
                      individualUser := { groupName := "Admin", userName := "user1", password := "pass1", verifyPassword := "pass1" } }
                    { success := true, message := "" } := by
  unfold Spec; decide
