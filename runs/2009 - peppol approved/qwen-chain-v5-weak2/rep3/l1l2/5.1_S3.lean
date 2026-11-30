import ContractForge
open ContractForge

-- 5.1/S3: Level of completeness: A VCD Package will show its full potential when all the requested attestations (all that are necessary to prove all requested criteria) are contained in it.

-- L0 spec

structure Input where
  attestations : List String
  requestedCriteria : List String
  deriving DecidableEq, Repr

structure Output where
  potentialShown : Bool
  missingAttestations : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.attestations ≠ [] ∧ i.requestedCriteria ≠ []
  post := fun i o => o.potentialShown = true ↔
    (i.requestedCriteria.all (fun c => ∃ a ∈ i.attestations, a = c) = true) ∧
    (o.missingAttestations = [] ↔
      (i.requestedCriteria.all (fun c => ∃ a ∈ i.attestations, a = c) = true))

example : Spec.pre { attestations := ["A1", "A2", "A3"], requestedCriteria := ["C1", "C2", "C3"] } ∧ Spec.post { attestations := ["A1", "A2", "A3"], requestedCriteria := ["C1", "C2", "C3"] } { potentialShown := false, missingAttestations := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { potentialShown := (x.requestedCriteria.all (fun c => ∃ a ∈ x.attestations, a = c) = true),
    missingAttestations := if (x.requestedCriteria.all (fun c => ∃ a ∈ x.attestations, a = c) = true) then [] else x.requestedCriteria }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
