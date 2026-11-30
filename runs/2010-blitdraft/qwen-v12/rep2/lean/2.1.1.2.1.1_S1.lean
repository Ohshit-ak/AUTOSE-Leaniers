import ContractForge
open ContractForge

-- 2.1.1.2.1.1/S1: A user with admin privileges shall be able to Add/Create a new user and associate the user with specified role(s) in the system.
-- compiles: True · rejects_bad_example: None · checked: True

structure Role where
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Input where
  username : String
  roles    : List Role
  admin    : Bool
  deriving DecidableEq, Repr

structure Output where
  success  : Bool
  user     : User
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.admin = true
  post := fun i o => 
    o.success = true ∧
    (o.user.username = i.username) ∧
    (o.user.roles = i.roles)

example : Spec.pre { username := "admin1", roles := [], admin := true } ∧
          Spec.post { username := "admin1", roles := [], admin := true }
                    { success := true, user := { username := "admin1", roles := [] } } := by
  unfold Spec; decide
