import ContractForge
open ContractForge

-- 3.2.4.9/S9: Requirement If attestations are described sufficiently in multiple lingual versions they SHOULD be included first to stages 3 and 4.
-- compiles: True · rejects_bad_example: True · checked: True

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
