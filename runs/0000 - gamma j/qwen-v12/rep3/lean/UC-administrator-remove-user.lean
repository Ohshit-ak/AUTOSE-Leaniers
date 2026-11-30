import ContractForge
open ContractForge

-- UC-administrator-remove-user: Remove User: Remove a user from the system.
-- compiles: True · rejects_bad_example: None · checked: False

structure User where
  username : String
  deriving DecidableEq, Repr

structure Input where
  users : List User
  username : String
  deriving DecidableEq, Repr

structure Output where
  users : List User
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o => o.deleted = true ∧
                     (∃ u ∈ i.users, u.username = i.username) ∧
                     (o.users = i.users.filter (fun u => u.username ≠ i.username))

example : Spec.pre { users := [{ username := "alice" }, { username := "bob" }],
                     username := "bob" } ∧
          Spec.post { users := [{ username := "alice" }, { username := "bob" }],
                      username := "bob" }
                    { users := [{ username := "alice" }], deleted := true } := by
  unfold Spec; decide
