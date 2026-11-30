import ContractForge
open ContractForge

-- 1.1/S4: When a contracting authority publishes a contract notice, it shall include the selection, qualification and nonexclusion criteria.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  selectionCriteria : String
  qualificationCriteria : String
  nonExclusionCriteria : String
  deriving DecidableEq, Repr

structure Output where
  contractNotice : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectionCriteria ≠ "" ∧ i.qualificationCriteria ≠ "" ∧ i.nonExclusionCriteria ≠ ""
  post := fun i o => o.contractNotice = i.selectionCriteria ++ " " ++ i.qualificationCriteria ++ " " ++ i.nonExclusionCriteria

example : Spec.pre { selectionCriteria := "Technical expertise", qualificationCriteria := "Financial stability", nonExclusionCriteria := "No conflicts of interest" } ∧
          Spec.post { selectionCriteria := "Technical expertise", qualificationCriteria := "Financial stability", nonExclusionCriteria := "No conflicts of interest" }
                    { contractNotice := "Technical expertise Financial stability No conflicts of interest" } := by
  unfold Spec; decide
