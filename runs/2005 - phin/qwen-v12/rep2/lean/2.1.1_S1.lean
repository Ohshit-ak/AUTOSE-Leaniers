import ContractForge
open ContractForge

-- 2.1.1/S1: Systems designed to support OM must offer configuration flexibility so that new data fields, entities, entity types and relationship types may be added to capture information unique to each particular health event.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  dataFields   : List String
  entities     : List String
  entityTypes  : List String
  relationshipTypes : List String
  deriving DecidableEq, Repr

structure Output where
  dataFields   : List String
  entities     : List String
  entityTypes  : List String
  relationshipTypes : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.dataFields = i.dataFields ∧
                     o.entities = i.entities ∧
                     o.entityTypes = i.entityTypes ∧
                     o.relationshipTypes = i.relationshipTypes

example : Spec.pre { dataFields := ["symptoms", "location", "patientID"],
                     entities := ["symptoms", "location", "patient"],
                     entityTypes := ["symptom", "place", "person"],
                     relationshipTypes := ["observes", "locatedIn", "hasID"] } ∧
          Spec.post { dataFields := ["symptoms", "location", "patientID"],
                      entities := ["symptoms", "location", "patient"],
                      entityTypes := ["symptom", "place", "person"],
                      relationshipTypes := ["observes", "locatedIn", "hasID"] }
                    { dataFields := ["symptoms", "location", "patientID"],
                      entities := ["symptoms", "location", "patient"],
                      entityTypes := ["symptom", "place", "person"],
                      relationshipTypes := ["observes", "locatedIn", "hasID"] } := by
  unfold Spec; decide
