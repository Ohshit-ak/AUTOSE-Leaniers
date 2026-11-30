import ContractForge
open ContractForge

-- 2.2.2.4/S1: Systems supporting OM should have the ability to capture changes to the case definition that occur as the health event evolves.
-- compiles: True · rejects_bad_example: True · checked: True

structure CaseDefinition where
  criteria : String
  deriving DecidableEq, Repr

structure HealthEvent where
  caseDefinitions : List CaseDefinition
  deriving DecidableEq, Repr

structure Input where
  currentCaseDefinition : CaseDefinition
  evolvingHealthEvent   : HealthEvent
  deriving DecidableEq, Repr

structure Output where
  updatedHealthEvent    : HealthEvent
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.evolvingHealthEvent.caseDefinitions.Nodup
  post := fun i o => o.updatedHealthEvent.caseDefinitions = i.evolvingHealthEvent.caseDefinitions ++ [i.currentCaseDefinition] ∧
                     o.updatedHealthEvent.caseDefinitions.Nodup

example : Spec.pre { currentCaseDefinition := { criteria := "symptoms" },
                     evolvingHealthEvent := { caseDefinitions := [{ criteria := "fever" }] } } ∧
          Spec.post { currentCaseDefinition := { criteria := "symptoms" },
                      evolvingHealthEvent := { caseDefinitions := [{ criteria := "fever" }] } }
                    { updatedHealthEvent := { caseDefinitions := [{ criteria := "fever" }, { criteria := "symptoms" }] } } := by
  unfold Spec; decide
