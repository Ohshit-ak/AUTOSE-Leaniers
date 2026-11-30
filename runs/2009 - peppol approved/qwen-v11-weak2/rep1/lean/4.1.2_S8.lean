import ContractForge
open ContractForge

-- 4.1.2/S8: Even if a country hasn't defined a pilot implementation for a VCD it can receive and interpret a VCD according to the information provided by the pre-VCD mapping tool.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vcdData : String
  eligibilityCertificates : List String
  deriving DecidableEq, Repr

structure Output where
  interpretedVCD : String
  validCertificates : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => 
    o.interpretedVCD = i.vcdData ∧
    o.validCertificates = i.eligibilityCertificates.filter (fun c => c ≠ "")

example : Spec.pre { vcdData := "VCD123", eligibilityCertificates := ["CERT1", "CERT2", "" ] } ∧
          Spec.post { vcdData := "VCD123", eligibilityCertificates := ["CERT1", "CERT2", "" ] }
                    { interpretedVCD := "VCD123", validCertificates := ["CERT1", "CERT2"] } := by
  unfold Spec; decide
