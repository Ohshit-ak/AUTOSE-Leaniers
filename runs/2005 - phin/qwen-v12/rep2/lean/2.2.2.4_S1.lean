import ContractForge
open ContractForge

-- 2.2.2.4/S1: Systems supporting OM should have the ability to capture changes to the case definition that occur as the health event evolves.
-- compiles: True · rejects_bad_example: None · checked: True

structure CaseDefinition where
  criteria : String
  deriving DecidableEq, Repr

structure Input where
  caseDefinitions : List CaseDefinition
  deriving DecidableEq, Repr

structure Output where
  caseDefinitions : List CaseDefinition
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.caseDefinitions.Nodup
  post := fun i o => o.caseDefinitions.Nodup ∧
                     ∀ cd ∈ i.caseDefinitions, ∃ oc ∈ o.caseDefinitions, oc.criteria = cd.criteria

example : Spec.pre { caseDefinitions := [{ criteria := "fever" }, { criteria := "cough" }] } ∧
          Spec.post { caseDefinitions := [{ criteria := "fever" }, { criteria := "cough" }] }
                     { caseDefinitions := [{ criteria := "fever" }, { criteria := "cough" }] } := by
  unfold Spec; decide
