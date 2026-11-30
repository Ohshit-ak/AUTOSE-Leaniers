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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  attestationMatch : Bool
  stage            : Nat
  deriving DecidableEq, Repr

def ComputeStageContract : Contract Input Mid where
  pre  := fun i => i.attestation ≠ "" ∧ i.attestationEn ≠ "" ∧ i.attestationFr ≠ ""
  post := fun i m => m.attestationMatch = (i.attestation = i.attestationEn ∧ i.attestation = i.attestationFr) ∧
                     (m.stage = 3 ∨ m.stage = 4)

def DetermineOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.included = m.attestationMatch ∧
                     (o.stage = 3 ∨ o.stage = 4) ∧
                     (o.included = false ↔ (m.stage = 1 ∨ m.stage = 2))

theorem po1 : Contract.Compatible ComputeStageContract DetermineOutputContract := by
  discharge_po1 [ComputeStageContract, DetermineOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeStageContract.seq DetermineOutputContract) Spec := by
  discharge_po2 [ComputeStageContract, DetermineOutputContract, Spec]

-- L2 ComputeStageContract (success=True)

def ComputeStageContractImpl (x : Input) : Mid :=
  { attestationMatch := x.attestation = x.attestationEn ∧ x.attestation = x.attestationFr,
    stage := 3 }

theorem ComputeStageContractImpl_ok : ComputeStageContract.Satisfies ComputeStageContractImpl := by
  discharge_po3 [ComputeStageContract, ComputeStageContractImpl]

-- L2 DetermineOutputContract (success=False)

def DetermineOutputContractImpl (x : Mid) : Output :=
  { included := x.attestationMatch,
    stage := if x.stage = 1 ∨ x.stage = 2 then 1 else 3 }
