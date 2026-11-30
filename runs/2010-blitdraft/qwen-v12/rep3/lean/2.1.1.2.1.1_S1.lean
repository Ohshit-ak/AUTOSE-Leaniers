import ContractForge
open ContractForge

-- 2.1.1.2.1.1/S1: A user with admin privileges shall be able to Add/Create a new user and associate the user with specified role(s) in the system.
-- compiles: True · rejects_bad_example: False · checked: False

structure Role where
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  password : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Input where
  username   : String
  password   : String
  roles      : List Role
  adminUser  : User
  deriving DecidableEq, Repr

structure Output where
  user      : User
  success   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.adminUser.roles.any (fun r => r.name = "admin")
  post := fun i o => (o.success = true ↔
    o.user.username = i.username ∧
    o.user.password = i.password ∧
    o.user.roles = i.roles) ∧
    (o.success = false → o.user = User.mk "" "" [])

example : Spec.pre { username := "admin", password := "admin123", roles := [Role.mk "admin"],
                     adminUser := { username := "admin", password := "admin123", roles := [Role.mk "admin"] } } ∧
          Spec.post { username := "admin", password := "admin123", roles := [Role.mk "admin"],
                      adminUser := { username := "admin", password := "admin123", roles := [Role.mk "admin"] } }
                    { user := { username := "admin", password := "admin123", roles := [Role.mk "admin"] }, success := true } := by
  unfold Spec; decide
