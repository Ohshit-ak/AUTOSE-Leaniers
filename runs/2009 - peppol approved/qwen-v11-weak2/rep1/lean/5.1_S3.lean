import ContractForge
open ContractForge

-- 5.1/S3: Level of completeness: A VCD Package will show its full potential when all the requested attestations (all that are necessary to prove all requested criteria) are contained in it.
-- compiles: True · rejects_bad_example: True · checked: True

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
