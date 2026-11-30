import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)

-- L0 spec

structure Call where
  content : String
  deriving DecidableEq, Repr

structure Input where
  content : String
  isErgonomic : Bool
  isNoiseAvoidance : Bool
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.content ≠ ""
  post := fun i o => (o.accepted = true ↔
    (i.isErgonomic = true ∨ i.isNoiseAvoidance = true))

example : Spec.pre { content := "Test call", isErgonomic := true, isNoiseAvoidance := false } ∧
          Spec.post { content := "Test call", isErgonomic := true, isNoiseAvoidance := false }
                    { accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide ((x.isErgonomic = true ∨ x.isNoiseAvoidance = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
