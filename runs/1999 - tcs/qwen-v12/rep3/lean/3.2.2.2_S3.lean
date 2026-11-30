import ContractForge
open ContractForge

-- 3.2.2.2/S3: The TCS shall receive, process, and present payload data to the operator so that the status of the payload can be determined. [SSS151]
-- compiles: True · rejects_bad_example: None · checked: False

structure Payload where
  status : String
  deriving DecidableEq, Repr

structure Input where
  payloadData : String
  deriving DecidableEq, Repr

structure Output where
  status : String
  presenting : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloadData ≠ ""
  post := fun i o => o.status = i.payloadData ∧ o.presenting = true

example : Spec.pre { payloadData := "active" } ∧
          Spec.post { payloadData := "active" }
                    { status := "active", presenting := true } := by
  unfold Spec; decide
