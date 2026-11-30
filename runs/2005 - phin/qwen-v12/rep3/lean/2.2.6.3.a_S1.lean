import ContractForge
open ContractForge

-- 2.2.6.3.a/S1: Clinical specimen data should include information about the specimen source/site from which the specimen was taken, symptom date of onset, and whether the sample is acute or convalescent.
-- compiles: True · rejects_bad_example: None · checked: True

structure Specimen where
  source    : String
  symptomOnset : Nat
  acuteConvalescent : Bool
  deriving DecidableEq, Repr

structure Input where
  specimen : Specimen
  deriving DecidableEq, Repr

structure Output where
  source    : String
  symptomOnset : Nat
  acuteConvalescent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimen.source ≠ "" ∧ 0 < i.specimen.symptomOnset
  post := fun i o => o.source = i.specimen.source ∧
                     o.symptomOnset = i.specimen.symptomOnset ∧
                     o.acuteConvalescent = i.specimen.acuteConvalescent

example : Spec.pre { specimen := { source := "nose", symptomOnset := 5, acuteConvalescent := true } } ∧
          Spec.post { specimen := { source := "nose", symptomOnset := 5, acuteConvalescent := true } }
                    { source := "nose", symptomOnset := 5, acuteConvalescent := true } := by
  unfold Spec; decide
