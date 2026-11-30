import ContractForge
open ContractForge

-- 2.2.6.2/S1: The subject of a specimen/sample collected for laboratory testing must be linked to the specimen/sample by an identifier (i.e., Subject ID) that is unique within the jurisdiction.
-- compiles: True · rejects_bad_example: True · checked: True

structure Specimen where
  subjectId : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  jurisdictionSize : Nat
  uniqueSubjectIds : Bool
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.all (fun s => s.subjectId ≠ "" ∧ s.subjectId.length > 0)
  post := fun i o => (o.specimens = i.specimens.filter (fun s => s.subjectId.length > 0) ↔ i.uniqueSubjectIds) ∧
                     o.specimens.all (fun s => s.subjectId.length > 0) ∧
                     (o.specimens.all (fun s => o.specimens.all (fun t => s.subjectId ≠ t.subjectId)) ↔ i.uniqueSubjectIds)

example : Spec.pre { specimens := [], jurisdictionSize := 1000, uniqueSubjectIds := true } ∧ Spec.post { specimens := [], jurisdictionSize := 1000, uniqueSubjectIds := true } { specimens := [] } := by
  unfold Spec; decide
