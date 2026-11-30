import ContractForge
open ContractForge

-- 4/audit-module/R6: The System must be able to capture and store violations (i.e. A user's attempts to access a case to which he is denied access), and (where violations can validly be attempted) attempted violations, of access control mechanisms.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { violations := x.deniedAccess,
    attemptedViolations := x.userAttempts }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
