import ContractForge
open ContractForge

-- iv/S3: If yes, then the user should mark that Claim (Treatment Form) status as Rejected and send back to VSP.
-- compiles: False · rejects_bad_example: None · checked: False

structure Claim where
  status : String
  deriving DecidableEq, Repr

structure Input where
  isRejected : Bool
  claim      : Claim
  deriving DecidableEq, Repr

structure Output where
  claim      : Claim
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isRejected = true
  post := fun i o => (o.claim.status = "Rejected" ↔ i.isRejected = true) ∧
                     (o.claim = i.claim)

example : Spec.pre { isRejected := true, claim := { status := "Pending" } } ∧
          Spec.post { isRejected := true, claim := { status := "Pending" } }
                    { claim := { status := "Rejected" } } := by
  unfold Spec; decide
