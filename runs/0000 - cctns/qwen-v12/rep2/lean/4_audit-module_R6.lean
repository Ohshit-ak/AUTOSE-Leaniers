import ContractForge
open ContractForge

-- 4/audit-module/R6: The System must be able to capture and store violations (i.e. A user's attempts to access a case to which he is denied access), and (where violations can validly be attempted) attempted violations, of access control mechanisms.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  user_id : Nat
  case_id : Nat
  access_granted : Bool
  deriving DecidableEq, Repr

structure Output where
  violation : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.violation = true ↔ (i.access_granted = false)

example : Spec.pre { user_id := 1, case_id := 2, access_granted := false } ∧
          Spec.post { user_id := 1, case_id := 2, access_granted := false }
                    { violation := true } := by
  unfold Spec; decide
