import ContractForge
open ContractForge

-- 1.1/S1: A VCD will facilitate electronic Tendering by providing cross-border data and document solution that contains the necessary attestations and certificates typically required in eTendering.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  companyData : String
  attestations : List String
  certificates : List String
  deriving DecidableEq, Repr

structure Output where
  vcd : String
  tenderingReady : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyData ≠ "" ∧ i.attestations.Nodup ∧ i.certificates.Nodup
  post := fun i o => o.tenderingReady = true ↔
    (o.vcd = i.companyData ++ "\n" ++ (i.attestations.map (fun a => "Attestation: " ++ a)) ++ "\n" ++ (i.certificates.map (fun c => "Certificate: " ++ c))) ∧
    o.vcd.length > 0

example : Spec.pre { companyData := "Company A", attestations := ["Attestation1", "Attestation2"], certificates := ["Cert1", "Cert2"] } ∧
          Spec.post { companyData := "Company A", attestations := ["Attestation1", "Attestation2"], certificates := ["Cert1", "Cert2"] }
                    { vcd := "Company A\nAttestation: Attestation1\nAttestation: Attestation2\nCertificate: Cert1\nCertificate: Cert2", tenderingReady := true } := by
  unfold Spec; decide
