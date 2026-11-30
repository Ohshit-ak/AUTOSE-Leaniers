import ContractForge
open ContractForge

-- 2.2.2.4/S1: Systems supporting OM should have the ability to capture changes to the case definition that occur as the health event evolves.
-- compiles: True · rejects_bad_example: True · checked: True

structure CaseDefinition where
  criteria : String
  version  : Nat
  deriving DecidableEq, Repr

structure Input where
  currentDefinition : CaseDefinition
  newCriteria       : String
  newVersion        : Nat
  deriving DecidableEq, Repr

structure Output where
  updatedDefinition : CaseDefinition
  versionChanged    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newVersion > i.currentDefinition.version
  post := fun i o => o.updatedDefinition.criteria = i.newCriteria ∧
                     o.updatedDefinition.version = i.newVersion ∧
                     o.versionChanged = (i.newVersion > i.currentDefinition.version)

example : Spec.pre { currentDefinition := { criteria := "Symptoms", version := 1 },
                     newCriteria := "Fever", newVersion := 2 } ∧
          Spec.post { currentDefinition := { criteria := "Symptoms", version := 1 },
                      newCriteria := "Fever", newVersion := 2 }
                    { updatedDefinition := { criteria := "Fever", version := 2 },
                      versionChanged := true } := by
  unfold Spec; decide
