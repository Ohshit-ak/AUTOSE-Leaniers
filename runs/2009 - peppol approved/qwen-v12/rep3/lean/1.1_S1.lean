import ContractForge
open ContractForge

-- 1.1/S1: A VCD will facilitate electronic Tendering by providing cross-border data and document solution that contains the necessary attestations and certificates typically required in eTendering.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  companyData : String
  certificates : List String
  attestations : List String
  deriving DecidableEq, Repr

structure Output where
  vcd : String
  tenderingReady : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyData ≠ "" ∧ i.certificates.Nodup ∧ i.attestations.Nodup
  post := fun i o => o.tenderingReady = true ↔
    (o.vcd = i.companyData ++ "\n" ++ (i.certificates.map (fun c => "Certificate: " ++ c)) ++ "\n" ++ (i.attestations.map (fun a => "Attestation: " ++ a))) ∧
    o.vcd.length > 0

example : Spec.pre { companyData := "Company ABC", certificates := ["Cert1", "Cert2"], attestations := ["Attest1", "Attest2"] } ∧
          Spec.post { companyData := "Company ABC", certificates := ["Cert1", "Cert2"], attestations := ["Attest1", "Attest2"] }
                    { vcd := "Company ABC\nCertificate: Cert1\nCertificate: Cert2\nAttestation: Attest1\nAttestation: Attest2", tenderingReady := true } := by
  unfold Spec; decide
