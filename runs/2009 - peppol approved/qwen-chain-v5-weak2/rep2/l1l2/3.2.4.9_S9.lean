import ContractForge
open ContractForge

-- 3.2.4.9/S9: Requirement If attestations are described sufficiently in multiple lingual versions they SHOULD be included first to stages 3 and 4.

-- L0 spec

structure Input where
  attestations : List String
  includeFirst : Bool
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.attestations.length ≥ 2
  post := fun i o => o.included = true ↔
    (i.includeFirst = true ∧ i.attestations.all (fun s => s.toList.all Char.isAlpha = true) = true)

example : Spec.pre { attestations := ["attestation1", "attestation2"], includeFirst := true } ∧ Spec.post { attestations := ["attestation1", "attestation2"], includeFirst := true } { included := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { included := decide ((x.includeFirst = true ∧ x.attestations.all (fun s => s.toList.all Char.isAlpha = true) = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
