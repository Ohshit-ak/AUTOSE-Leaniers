import ContractForge
open ContractForge

-- 2.1.1.2.1.5/S1: The user shall be able to create/add a new user manually or from a template.

-- L0 spec

structure User where
  username : String
  password : String
  email    : String
  role     : String
  deriving DecidableEq, Repr

structure Input where
  users : List User
  template : Option User
  deriving DecidableEq, Repr

structure Output where
  users : List User
  added : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.template.isNone ∨ i.users.Nodup
  post := fun i o => o.added = true ↔
    (i.template.isNone →
      ∃ u ∈ i.users, u.username ≠ "" ∧ u.password ≠ "" ∧ u.email ≠ "" ∧ u.role ≠ "" ∧
      o.users.contains u ∧ o.users.count u = i.users.count u + 1) ∧
    (i.template.isSome →
      o.users.contains (i.template.getD { username := "", password := "", email := "", role := "" }) ∧
      o.users.count (i.template.getD { username := "", password := "", email := "", role := "" }) = i.users.count (i.template.getD { username := "", password := "", email := "", role := "" }) + 1)

example : Spec.pre { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }], template := none } ∧ Spec.post { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }], template := none } { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }], added := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { users := x.users,
    added := x.template.isNone →
      ∃ u ∈ x.users, u.username ≠ "" ∧ u.password ≠ "" ∧ u.email ≠ "" ∧ u.role ≠ "" ∧
      x.users.contains u ∧ x.users.count u = x.users.count u + 1 }
