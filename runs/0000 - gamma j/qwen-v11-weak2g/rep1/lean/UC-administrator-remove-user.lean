import ContractForge
open ContractForge

-- UC-administrator-remove-user: Remove User: Remove a user from the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure User where
  username : String
  deriving DecidableEq, Repr

structure Account where
  user     : User
  deriving DecidableEq, Repr

structure Input where
  users : List User
  selectedUser : User
  deriving DecidableEq, Repr

structure Output where
  users : List User
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedUser.username ≠ ""
  post := fun i o => (o.deleted = true ↔
    ∃ u ∈ i.users, u.username = i.selectedUser.username) ∧
    (o.users.length < i.users.length →
      ∃ u ∈ i.users, u.username = i.selectedUser.username →
        o.users = i.users.filter (fun u' => u'.username ≠ i.selectedUser.username)) ∧
    o.deleted = (o.users.length < i.users.length)

example : Spec.pre { users := [{ username := "Alice" }, { username := "Bob" }],
                     selectedUser := { username := "Alice" } } ∧
          Spec.post { users := [{ username := "Alice" }, { username := "Bob" }],
                      selectedUser := { username := "Alice" } }
                    { users := [{ username := "Bob" }], deleted := true } := by
  unfold Spec; decide
