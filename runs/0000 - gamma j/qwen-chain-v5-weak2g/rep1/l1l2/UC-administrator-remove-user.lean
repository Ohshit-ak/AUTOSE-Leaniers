import ContractForge
open ContractForge

-- UC-administrator-remove-user: Remove User: Remove a user from the system.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { users := x.users.filter (fun u' => u'.username ≠ x.selectedUser.username),
    deleted := decide (∃ u ∈ x.users, u.username = x.selectedUser.username) }
