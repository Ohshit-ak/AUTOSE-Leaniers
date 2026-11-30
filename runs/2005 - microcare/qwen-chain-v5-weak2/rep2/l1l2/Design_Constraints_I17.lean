import ContractForge
open ContractForge

-- Design Constraints/I17: Claim Status - Status of the claim is depends information available in the Claim, if any false data or any mandatory information is available in Claim, then the claims status will change, if the value of status is not "Accepted" then the claim will be stored in quarantine area and can able to precede it further from its status. The system should have a provision to capture the reason suppose if the claim status is "Rejection or Quarantine"

-- L0 spec

structure Claim where
  status    : String
  reason    : Option String
  deriving DecidableEq, Repr

structure Input where
  claim     : Claim
  deriving DecidableEq, Repr

structure Output where
  claim     : Claim
  status    : String
  reason    : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claim.status ≠ "Accepted"
  post := fun i o => o.claim = i.claim ∧
                     (o.status = "Quarantine" ↔ o.claim.status = "Quarantine") ∧
                     (o.status = "Rejection" ↔ o.claim.status = "Rejection") ∧
                     (o.reason = some "Invalid data" ↔ o.claim.status = "Quarantine") ∧
                     (o.reason = some "Missing mandatory information" ↔ o.claim.status = "Rejection")

example : Spec.pre { claim := { status := "Quarantine", reason := some "Invalid data" } } ∧
          Spec.post { claim := { status := "Quarantine", reason := some "Invalid data" } }
                     { claim := { status := "Quarantine", reason := some "Invalid data" }, status := "Quarantine", reason := some "Invalid data" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  claim     : Claim
  status    : String
  reason    : Option String
  deriving DecidableEq, Repr

def ComputeStatusContract : Contract Input Mid where
  pre  := fun i => i.claim.status ≠ "Accepted"
  post := fun i m => m.claim = i.claim ∧
                     (m.status = "Quarantine" ↔ m.claim.status = "Quarantine") ∧
                     (m.status = "Rejection" ↔ m.claim.status = "Rejection")

def FinalizeClaimContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.claim = m.claim ∧
                     (o.status = "Quarantine" ↔ m.status = "Quarantine") ∧
                     (o.status = "Rejection" ↔ m.status = "Rejection") ∧
                     (o.reason = some "Invalid data" ↔ m.status = "Quarantine") ∧
                     (o.reason = some "Missing mandatory information" ↔ m.status = "Rejection")

theorem po1 : Contract.Compatible ComputeStatusContract FinalizeClaimContract := by
  discharge_po1 [ComputeStatusContract, FinalizeClaimContract, Spec]

theorem po2 : Contract.Refines (ComputeStatusContract.seq FinalizeClaimContract) Spec := by
  discharge_po2 [ComputeStatusContract, FinalizeClaimContract, Spec]

-- L2 ComputeStatusContract (success=True)

def ComputeStatusContractImpl (x : Input) : Mid :=
  { claim := x.claim,
    status := if x.claim.status = "Quarantine" then "Quarantine" else if x.claim.status = "Rejection" then "Rejection" else "Other",
    reason := none }

theorem ComputeStatusContractImpl_ok : ComputeStatusContract.Satisfies ComputeStatusContractImpl := by
  discharge_po3 [ComputeStatusContract, ComputeStatusContractImpl]

-- L2 FinalizeClaimContract (success=True)

def FinalizeClaimContractImpl (x : Mid) : Output :=
  { claim := x.claim,
    status := if x.status = "Quarantine" then "Quarantine" else if x.status = "Rejection" then "Rejection" else "Accepted",
    reason := if x.status = "Quarantine" then some "Invalid data" else if x.status = "Rejection" then some "Missing mandatory information" else none }

theorem FinalizeClaimContractImpl_ok : FinalizeClaimContract.Satisfies FinalizeClaimContractImpl := by
  discharge_po3 [FinalizeClaimContract, FinalizeClaimContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FinalizeClaimContractImpl ∘ ComputeStatusContractImpl) :=
  Contract.system_sound po1 po2 ComputeStatusContractImpl_ok FinalizeClaimContractImpl_ok
