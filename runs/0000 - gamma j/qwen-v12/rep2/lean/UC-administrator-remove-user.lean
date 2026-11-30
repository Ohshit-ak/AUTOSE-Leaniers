import ContractForge
open ContractForge

-- UC-administrator-remove-user: Remove User: Remove a user from the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Account where
  username : String
  deriving DecidableEq, Repr

structure Input where
  accounts : List Account
  username : String
  deriving DecidableEq, Repr

structure Output where
  accounts : List Account
  deleted  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.accounts.Nodup ∧ i.username ≠ ""
  post := fun i o => o.deleted = true ∧
                     ∃ a ∈ i.accounts, a.username = i.username ∧
                     o.accounts = i.accounts.erase a ∧
                     o.accounts.Nodup

example : Spec.pre { accounts := [{ username := "john" }, { username := "jane" }],
                     username := "john" } ∧
          Spec.post { accounts := [{ username := "john" }, { username := "jane" }],
                      username := "john" }
                    { accounts := [{ username := "jane" }], deleted := true } := by
  unfold Spec; decide
