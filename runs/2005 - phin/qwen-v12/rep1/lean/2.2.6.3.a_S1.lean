import ContractForge
open ContractForge

-- 2.2.6.3.a/S1: Clinical specimen data should include information about the specimen source/site from which the specimen was taken, symptom date of onset, and whether the sample is acute or convalescent.
-- compiles: True · rejects_bad_example: True · checked: True

structure Specimen where
  source  : String
  symptomDate : Nat
  acute  : Bool
  convalescent : Bool
  deriving DecidableEq, Repr

structure Input where
  specimen : Specimen
  deriving DecidableEq, Repr

structure Output where
  specimen : Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimen.source ≠ "" ∧
                   i.specimen.symptomDate < 9999 ∧
                   (i.specimen.acute ∨ i.specimen.convalescent)
  post := fun i o => (o.specimen.source = i.specimen.source ∧
                      o.specimen.symptomDate = i.specimen.symptomDate ∧
                      o.specimen.acute = i.specimen.acute ∧
                      o.specimen.convalescent = i.specimen.convalescent) ↔
                     (¬ (i.specimen.acute ∧ i.specimen.convalescent))

example : Spec.pre { specimen := { source := "throat", symptomDate := 2023, acute := true, convalescent := false } } ∧
          Spec.post { specimen := { source := "throat", symptomDate := 2023, acute := true, convalescent := false } }
                    { specimen := { source := "throat", symptomDate := 2023, acute := true, convalescent := false } } := by
  unfold Spec; decide

example : Spec.pre { specimen := { source := "throat", symptomDate := 2023, acute := true, convalescent := true } } ∧
          ¬ Spec.post { specimen := { source := "throat", symptomDate := 2023, acute := true, convalescent := true } }
                    { specimen := { source := "throat", symptomDate := 2023, acute := true, convalescent := true } } := by
  unfold Spec; decide
