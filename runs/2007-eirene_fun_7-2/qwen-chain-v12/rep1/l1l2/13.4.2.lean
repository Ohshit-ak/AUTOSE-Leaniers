import ContractForge
open ContractForge

-- 13.4.2: 13.4.2 The confirmation shall be generated automatically without input from the user. (M)

-- L0 spec

structure Input where
  emergencyCallId : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmationGenerated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.emergencyCallId ≠ 0
  post := fun i o => o.confirmationGenerated = true ∧
                     (o.confirmationGenerated = true ↔ i.emergencyCallId ≠ 0)

example : Spec.pre { emergencyCallId := 123 } ∧
          Spec.post { emergencyCallId := 123 }
                    { confirmationGenerated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmationGenerated := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
