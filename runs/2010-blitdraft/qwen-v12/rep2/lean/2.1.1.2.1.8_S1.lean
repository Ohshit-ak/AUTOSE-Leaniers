import ContractForge
open ContractForge

-- 2.1.1.2.1.8/S1: The system shall save the user info to the database with specified roles associated with divisions for the newly created/added user.
-- compiles: True · rejects_bad_example: None · checked: False

structure Role where
  name : String
  division : Nat
  deriving DecidableEq, Repr

structure User where
  username : String
  password : String
  roles : List Role
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  roles : List Role
  deriving DecidableEq, Repr

structure Output where
  username : String
  password : String
  roles : List Role
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.roles.Nodup
  post := fun i o => (o.username = i.username) ∧
                     (o.password = i.password) ∧
                     (o.roles = i.roles)

example : Spec.pre { username := "newuser", password := "password123", roles := [{ name := "admin", division := 1 }] } ∧
          Spec.post { username := "newuser", password := "password123", roles := [{ name := "admin", division := 1 }] }
                    { username := "newuser", password := "password123", roles := [{ name := "admin", division := 1 }] } := by
  unfold Spec; decide
