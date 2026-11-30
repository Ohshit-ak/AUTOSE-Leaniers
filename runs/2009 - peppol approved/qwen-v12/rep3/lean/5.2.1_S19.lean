import ContractForge
open ContractForge

-- 5.2.1/S19: Structural data of evidence will provide guidance for foreign contracting authorities to understand the evidences contained within a VCD and they can trust that general information since it is provided by national VCD service providers that take the role of trusted parties.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  vcdServiceProviders : List String
  evidenceStructures  : List String
  deriving DecidableEq, Repr

structure Output where
  guidanceProvided : Bool
  trustEstablished : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcdServiceProviders.Nodup ∧ i.evidenceStructures.Nodup
  post := fun i o => o.guidanceProvided = true ∧
                     o.trustEstablished = true ∧
                     (o.guidanceProvided = true ↔
                      ∀ v ∈ i.vcdServiceProviders, v ≠ "" ∧
                      ∀ e ∈ i.evidenceStructures, e ≠ "" ∧
                      ∃ g ∈ i.evidenceStructures, g.contains "general information" ∧
                      ∃ p ∈ i.vcdServiceProviders, p.contains "trusted party")

example : Spec.pre { vcdServiceProviders := [], evidenceStructures := ["generalInfo1", "generalInfo2"] } ∧ Spec.post { vcdServiceProviders := [], evidenceStructures := ["generalInfo1", "generalInfo2"] } { guidanceProvided := true, trustEstablished := true } := by
  unfold Spec; decide
