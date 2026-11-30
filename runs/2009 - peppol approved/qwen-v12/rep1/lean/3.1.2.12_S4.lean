import ContractForge
open ContractForge

-- 3.1.2.12/S4: Requirement An economic operator MUST be able to act as an issuing body for candidate statements or other evidence that cannot be directly or electronically retrieved by the VCD system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  economicOperatorId : String
  candidateStatements : List String
  evidence : List String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.economicOperatorId ≠ ""
  post := fun i o => (o.accepted = true ↔
    (i.candidateStatements ≠ [] ∨ i.evidence ≠ []) ∧
    i.candidateStatements.all (fun s => s ≠ "") ∧
    i.evidence.all (fun e => e ≠ ""))

example : Spec.pre { economicOperatorId := "OP123", candidateStatements := ["CS1"], evidence := ["E1"] } ∧
          Spec.post { economicOperatorId := "OP123", candidateStatements := ["CS1"], evidence := ["E1"] }
                    { accepted := true } := by
  unfold Spec; decide
