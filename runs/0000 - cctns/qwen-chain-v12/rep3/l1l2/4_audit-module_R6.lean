import ContractForge
open ContractForge

-- 4/audit-module/R6: The System must be able to capture and store violations (i.e. A user's attempts to access a case to which he is denied access), and (where violations can validly be attempted) attempted violations, of access control mechanisms.

-- L0 spec

structure Input where
  user_id   : Nat
  case_id   : Nat
  access    : Bool
  timestamp : Nat
  deriving DecidableEq, Repr

structure Output where
  user_id   : Nat
  case_id   : Nat
  access    : Bool
  timestamp : Nat
  violation : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.access = false
  post := fun i o => o.user_id = i.user_id ∧
                     o.case_id = i.case_id ∧
                     o.access = i.access ∧
                     o.timestamp = i.timestamp ∧
                     o.violation = true

example : Spec.pre { user_id := 1, case_id := 2, access := false, timestamp := 100 } ∧
          Spec.post { user_id := 1, case_id := 2, access := false, timestamp := 100 }
                    { user_id := 1, case_id := 2, access := false, timestamp := 100, violation := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { user_id := x.user_id,
    case_id := x.case_id,
    access := x.access,
    timestamp := x.timestamp,
    violation := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
