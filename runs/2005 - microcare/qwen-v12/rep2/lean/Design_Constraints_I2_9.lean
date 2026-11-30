import ContractForge
open ContractForge

-- Design Constraints/I2#9: The system should have the provision to create any number of individual user under any user group. Each Individual User should have the following information Group Name (Selecting from User Group) User Name Password Verify Password
-- compiles: True · rejects_bad_example: None · checked: False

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
  individualUsers : List IndividualUser
  deriving DecidableEq, Repr

structure Output where
  individualUsers : List IndividualUser
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.individualUsers.length = 0
  post := fun i o =>
    o.individualUsers.length = i.individualUsers.length ∧
    ∀ u ∈ i.individualUsers, u.groupName ∈ i.userGroups.map (fun g => g.name) ∧
    u.userName ≠ "" ∧
    u.password = u.verifyPassword

example : Spec.pre { userGroups := [{ name := "Admin" }, { name := "User" }],
                     individualUsers := [] } ∧
          Spec.post { userGroups := [{ name := "Admin" }, { name := "User" }],
                      individualUsers := [] }
                    { individualUsers := [] } := by
  unfold Spec; decide
