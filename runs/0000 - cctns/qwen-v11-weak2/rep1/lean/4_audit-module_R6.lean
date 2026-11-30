import ContractForge
open ContractForge

-- 4/audit-module/R6: The System must be able to capture and store violations (i.e. A user's attempts to access a case to which he is denied access), and (where violations can validly be attempted) attempted violations, of access control mechanisms.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  userAttempts : List Nat
  deniedAccess : List Nat
  deriving DecidableEq, Repr

structure Output where
  violations  : List Nat
  attemptedViolations : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userAttempts ≠ [] ∧ i.deniedAccess ≠ []
  post := fun i o => o.violations = i.deniedAccess ∧
                     o.attemptedViolations = i.userAttempts

example : Spec.pre { userAttempts := [1, 2, 3], deniedAccess := [2, 3, 4] } ∧
          Spec.post { userAttempts := [1, 2, 3], deniedAccess := [2, 3, 4] }
                    { violations := [2, 3, 4], attemptedViolations := [1, 2, 3] } := by
  unfold Spec; decide
