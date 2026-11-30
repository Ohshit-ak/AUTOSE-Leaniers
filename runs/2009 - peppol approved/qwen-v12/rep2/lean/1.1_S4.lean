import ContractForge
open ContractForge

-- 1.1/S4: When a contracting authority publishes a contract notice, it shall include the selection, qualification and nonexclusion criteria.
-- compiles: True · rejects_bad_example: True · checked: True

structure ContractNotice where
  selectionCriteria : String
  qualificationCriteria : String
  nonExclusionCriteria : String
  deriving DecidableEq, Repr

structure Input where
  selectionCriteria : String
  qualificationCriteria : String
  nonExclusionCriteria : String
  deriving DecidableEq, Repr

structure Output where
  notice : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectionCriteria ≠ "" ∧ i.qualificationCriteria ≠ "" ∧ i.nonExclusionCriteria ≠ ""
  post := fun i o => o.notice = i.selectionCriteria ++ " " ++ i.qualificationCriteria ++ " " ++ i.nonExclusionCriteria

example : Spec.pre { selectionCriteria := "Experience in similar projects", qualificationCriteria := "Proven track record", nonExclusionCriteria := "No record of misconduct" } ∧
          Spec.post { selectionCriteria := "Experience in similar projects", qualificationCriteria := "Proven track record", nonExclusionCriteria := "No record of misconduct" }
                    { notice := "Experience in similar projects Proven track record No record of misconduct" } := by
  unfold Spec; decide
