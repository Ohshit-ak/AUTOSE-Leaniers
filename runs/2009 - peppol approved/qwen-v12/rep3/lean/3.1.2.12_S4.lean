import ContractForge
open ContractForge

-- 3.1.2.12/S4: Requirement An economic operator MUST be able to act as an issuing body for candidate statements or other evidence that cannot be directly or electronically retrieved by the VCD system.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  economicOperatorId : Nat
  candidateStatements : List String
  cannotBeRetrieved : Bool
  deriving DecidableEq, Repr

structure Output where
  issuedStatements : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.economicOperatorId ≠ 0 ∧ i.cannotBeRetrieved
  post := fun i o => (o.issuedStatements = i.candidateStatements ↔ i.cannotBeRetrieved) ∧
                     (o.issuedStatements.length = i.candidateStatements.length)

example : Spec.pre { economicOperatorId := 1, candidateStatements := ["stmt1", "stmt2"], cannotBeRetrieved := true } ∧
          Spec.post { economicOperatorId := 1, candidateStatements := ["stmt1", "stmt2"], cannotBeRetrieved := true }
                    { issuedStatements := ["stmt1", "stmt2"] } := by
  unfold Spec; decide
