import ContractForge
open ContractForge

-- 2.1.1.2.1.1/S1: A user with admin privileges shall be able to Add/Create a new user and associate the user with specified role(s) in the system.

-- L0 spec

structure Role where
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  password : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Output where
  userAdded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.roles.Nodup
  post := fun i o => o.userAdded = true ↔
    (i.roles.all (fun r => r ∈ i.roles) ∧
     ∃ u ∈ i.roles.map (fun r => r.name), u = i.username)

example : Spec.pre { username := "admin", password := "pass123", roles := [{ name := "admin" }] } ∧
          Spec.post { username := "admin", password := "pass123", roles := [{ name := "admin" }] }
                    { userAdded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { userAdded := decide ((x.roles.all (fun r => r ∈ x.roles) ∧
     ∃ u ∈ x.roles.map (fun r => r.name), u = x.username)) }
