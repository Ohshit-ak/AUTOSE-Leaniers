import ContractForge
open ContractForge

-- 3.2.4.9/S9: Requirement If attestations are described sufficiently in multiple lingual versions they SHOULD be included first to stages 3 and 4.
-- compiles: True · rejects_bad_example: True · checked: True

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
