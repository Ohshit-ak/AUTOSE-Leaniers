import ContractForge
open ContractForge

-- Design Constraints/I17: Claim Status - Status of the claim is depends information available in the Claim, if any false data or any mandatory information is available in Claim, then the claims status will change, if the value of status is not "Accepted" then the claim will be stored in quarantine area and can able to precede it further from its status. The system should have a provision to capture the reason suppose if the claim status is "Rejection or Quarantine"
-- compiles: True · rejects_bad_example: True · checked: True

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
