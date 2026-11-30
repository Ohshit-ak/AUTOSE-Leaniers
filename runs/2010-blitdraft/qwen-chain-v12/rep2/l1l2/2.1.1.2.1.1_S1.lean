import ContractForge
open ContractForge

-- 2.1.1.2.1.1/S1: A user with admin privileges shall be able to Add/Create a new user and associate the user with specified role(s) in the system.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := true,
    user := { username := x.username, roles := x.roles } }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
