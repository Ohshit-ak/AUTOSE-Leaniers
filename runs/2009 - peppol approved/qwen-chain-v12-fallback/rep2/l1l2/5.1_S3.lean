import ContractForge
open ContractForge

-- 5.1/S3: Level of completeness: A VCD Package will show its full potential when all the requested attestations (all that are necessary to prove all requested criteria) are contained in it.

-- L0 spec

structure Attestation where
  criteria : String
  deriving DecidableEq, Repr

structure VCDPackage where
  attestations : List Attestation
  deriving DecidableEq, Repr

structure Input where
  criteria : String
  attestations : List Attestation
  deriving DecidableEq, Repr

structure Output where
  shown : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ ""
  post := fun i o => o.shown = true ↔
    ∃ a ∈ i.attestations, a.criteria = i.criteria

example : Spec.pre { criteria := "security", attestations := [{ criteria := "security" }] } ∧
          Spec.post { criteria := "security", attestations := [{ criteria := "security" }] }
                    { shown := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { shown := decide (∃ a ∈ x.attestations, a.criteria = x.criteria) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
