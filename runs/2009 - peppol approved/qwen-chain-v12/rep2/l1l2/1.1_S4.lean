import ContractForge
open ContractForge

-- 1.1/S4: When a contracting authority publishes a contract notice, it shall include the selection, qualification and nonexclusion criteria.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { notice := x.selectionCriteria ++ " " ++ x.qualificationCriteria ++ " " ++ x.nonExclusionCriteria }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
