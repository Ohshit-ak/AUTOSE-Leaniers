import ContractForge
open ContractForge

-- 3.2.4.9/S9: Requirement If attestations are described sufficiently in multiple lingual versions they SHOULD be included first to stages 3 and 4.

-- L0 spec

structure Input where
  attestation : String
  attestationEn : String
  attestationFr : String
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  stage    : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.attestation ≠ "" ∧ i.attestationEn ≠ "" ∧ i.attestationFr ≠ ""
  post := fun i o => (o.included = true ↔ (i.attestation = i.attestationEn ∧ i.attestation = i.attestationFr) ∧ (o.stage = 3 ∨ o.stage = 4)) ∧
                     (o.included = false ↔ (i.attestation ≠ i.attestationEn ∨ i.attestation ≠ i.attestationFr) ∧ (o.stage = 1 ∨ o.stage = 2))

example : Spec.pre { attestation := "Attestation", attestationEn := "Attestation", attestationFr := "Attestation" } ∧
          Spec.post { attestation := "Attestation", attestationEn := "Attestation", attestationFr := "Attestation" }
                    { included := true, stage := 3 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { included := decide (x.attestation = x.attestationEn ∧ x.attestation = x.attestationFr),
    stage := if x.attestation = x.attestationEn ∧ x.attestation = x.attestationFr then
               if x.attestationEn = x.attestationFr then 4 else 3
             else
               if x.attestationEn = x.attestationFr then 2 else 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
