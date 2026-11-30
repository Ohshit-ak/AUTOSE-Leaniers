import ContractForge
open ContractForge

-- 2.1.1.2.1.8/S1: The system shall save the user info to the database with specified roles associated with divisions for the newly created/added user.
-- compiles: True · rejects_bad_example: True · checked: True

structure Role where
  name : String
  deriving DecidableEq, Repr

structure Division where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  roles    : List Role
  divisions : List Division
  deriving DecidableEq, Repr

structure Input where
  username : String
  roles    : List Role
  divisions : List Division
  hasRoles : Bool
  deriving DecidableEq, Repr

structure Output where
  username : String
  roles    : List Role
  divisions : List Division
  saved    : Bool
  hasRoles : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.roles.Nodup ∧ i.divisions.Nodup
  post := fun i o => (o.saved = true ↔ i.hasRoles) ∧
                     (o.saved = false → o.username = i.username ∧
                      o.roles = [] ∧
                      o.divisions = [] ∧
                      o.hasRoles = false)

example : Spec.pre { username := "newuser", roles := [{ name := "admin" }], divisions := [{ id := 1, name := "IT" }], hasRoles := true } ∧
          Spec.post { username := "newuser", roles := [{ name := "admin" }], divisions := [{ id := 1, name := "IT" }], hasRoles := true }
                    { username := "newuser", roles := [{ name := "admin" }], divisions := [{ id := 1, name := "IT" }], saved := true, hasRoles := true } := by
  unfold Spec; decide

example : Spec.pre { username := "newuser", roles := [], divisions := [], hasRoles := false } ∧
          Spec.post { username := "newuser", roles := [], divisions := [], hasRoles := false }
                    { username := "newuser", roles := [], divisions := [], saved := false, hasRoles := false } := by
  unfold Spec; decide
