import ContractForge
open ContractForge

-- 2.1.1.2.1.10/S1: The system shall perform a search in the Active Directory to verify the status of the user - Active/Inactive within the company-when the user attempts to create/add a new user in the [system name] system.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  username : String
  deriving DecidableEq, Repr

structure Output where
  status   : String
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o => o.status = "Active" ↔
    (o.message = "User is active." ↔ i.username ∈ activeUsers) ∧
    o.status = "Inactive" ↔
    (o.message = "User is inactive." ↔ i.username ∉ activeUsers)

example : Spec.pre { username := "john.doe" } ∧
          Spec.post { username := "john.doe" }
                    { status := "Active", message := "User is active." } := by
  unfold Spec; decide
