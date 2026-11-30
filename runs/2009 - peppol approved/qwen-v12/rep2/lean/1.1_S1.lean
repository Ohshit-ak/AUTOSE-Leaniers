import ContractForge
open ContractForge

-- 1.1/S1: A VCD will facilitate electronic Tendering by providing cross-border data and document solution that contains the necessary attestations and certificates typically required in eTendering.
-- compiles: False · rejects_bad_example: None · checked: False

structure Company where
  name        : String
  address     : String
  certifications : List String
  attestations : List String
  deriving DecidableEq, Repr

structure Input where
  company : Company
  deriving DecidableEq, Repr

structure Output where
  dossier : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.company.name ≠ "" ∧ i.company.address ≠ ""
  post := fun i o => o.dossier = i.company.name ++ "\n" ++ i.company.address ++ "\n" ++
                     (i.company.certifications.map (fun c => "Certification: " ++ c) ++ "\n") ++ 
                     (i.company.attestations.map (fun a => "Attestation: " ++ a) ++ "\n")

example : Spec.pre { company := { name := "Tech Innovations", address := "123 Tech St, City, Country", 
                                  certifications := ["ISO 9001", "ISO 14001"], attestations := ["Compliance"] } } ∧
          Spec.post { company := { name := "Tech Innovations", address := "123 Tech St, City, Country", 
                                   certifications := ["ISO 9001", "ISO 14001"], attestations := ["Compliance"] } }
                    { dossier := "Tech Innovations\n123 Tech St, City, Country\nCertification: ISO 9001\nCertification: ISO 14001\nAttestation: Compliance\n" } := by
  unfold Spec; decide
