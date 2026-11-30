import ContractForge
open ContractForge

-- 3.4.1/S8: This should greatly simplify the coordination problem posed by the large number of simultaneous users (as already described in the Capacity requirements, Section 3.2.2).

-- L0 spec

structure Input where
  userCount : Nat
  deriving DecidableEq, Repr

structure Output where
  userCount : Nat
  coordinationSimplified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userCount > 0
  post := fun i o => o.coordinationSimplified = true

example : Spec.pre { userCount := 100 } ∧
          Spec.post { userCount := 100 } { userCount := 100, coordinationSimplified := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { userCount := x.userCount,
    coordinationSimplified := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
