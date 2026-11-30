import ContractForge
open ContractForge

-- 2.1.1.2.1.10/S1: The system shall perform a search in the Active Directory to verify the status of the user - Active/Inactive within the company-when the user attempts to create/add a new user in the [system name] system.

-- L0 spec

structure User where
  username : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  users   : List User
  deriving DecidableEq, Repr

structure Output where
  user    : User
  status  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.users.Nodup
  post := fun i o => o.status = "Active" ↔
    ∃ u ∈ i.users, u.username = o.user.username ∧ u.status = "Active"

example : Spec.pre { users := [{ username := "john", status := "Active" },
                               { username := "jane", status := "Inactive" }] } ∧
          Spec.post { users := [{ username := "john", status := "Active" },
                                 { username := "jane", status := "Inactive" }] }
                    { user := { username := "john", status := "Active" }, status := "Active" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { user := x.users.find (fun u => u.status = "Active"), status := "Active" }
