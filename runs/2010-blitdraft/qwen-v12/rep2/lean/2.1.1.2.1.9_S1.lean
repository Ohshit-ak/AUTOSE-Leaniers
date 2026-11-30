import ContractForge
open ContractForge

-- 2.1.1.2.1.9/S1: The system shall perform a search on the [system name] user display name and user name columns in the user tables to find the user and verify the user's existence.
-- compiles: False · rejects_bad_example: None · checked: False

structure User where
  displayName : String
  userName    : String
  deriving DecidableEq, Repr

structure Input where
  searchName : String
  users      : List User
  deriving DecidableEq, Repr

structure Output where
  found      : Bool
  user       : Option User
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.searchName ≠ ""
  post := fun i o =>
    (o.message = "User not found." ↔ o.found = false) ∧
    (o.found = true ↔
      ∃ u ∈ i.users, u.displayName = i.searchName ∨ u.userName = i.searchName) ∧
    o.user = some (u | u ∈ i.users ∧ (u.displayName = i.searchName ∨ u.userName = i.searchName))

example : Spec.pre { searchName := "john", users := [{ displayName := "john", userName := "johndoe" }] } ∧
          Spec.post { searchName := "john", users := [{ displayName := "john", userName := "johndoe" }] }
                    { found := true, user := some { displayName := "john", userName := "johndoe" }, message := "" } := by
  unfold Spec; decide
