import ContractForge
open ContractForge

-- 5.2.1/S19: Structural data of evidence will provide guidance for foreign contracting authorities to understand the evidences contained within a VCD and they can trust that general information since it is provided by national VCD service providers that take the role of trusted parties.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vcdServiceProviders : List String
  evidenceStructures   : List String
  deriving DecidableEq, Repr

structure Output where
  guidanceProvided : Bool
  trustEstablished : Bool
  deriving DecidableEq, Repr

-- Helper function to check if a VCD service provider is not empty
def ProviderNotEmpty (v : String) : Bool := v ≠ ""

-- Helper function to check if evidence contains a VCD service provider
def EvidenceContainsProvider (e : String) (v : String) : Bool := e.contains v

def Spec : Contract Input Output where
  pre  := fun i => i.vcdServiceProviders.Nodup ∧ i.evidenceStructures.Nodup
  post := fun i o => o.guidanceProvided = true ↔
                     (o.trustEstablished = true ↔
                      i.vcdServiceProviders.all ProviderNotEmpty) ∧
                     (o.guidanceProvided = true ↔
                      i.evidenceStructures.all (fun e => 
                        i.vcdServiceProviders.all (fun v => EvidenceContainsProvider e v)))

example : Spec.pre { vcdServiceProviders := ["service1", "service2"], evidenceStructures := ["info1:service1", "info2:service2"] } ∧ Spec.post { vcdServiceProviders := ["service1", "service2"], evidenceStructures := ["info1:service1", "info2:service2"] } { guidanceProvided := false, trustEstablished := false } := by
  unfold Spec; decide
