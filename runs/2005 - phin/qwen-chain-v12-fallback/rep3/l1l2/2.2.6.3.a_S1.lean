import ContractForge
open ContractForge

-- 2.2.6.3.a/S1: Clinical specimen data should include information about the specimen source/site from which the specimen was taken, symptom date of onset, and whether the sample is acute or convalescent.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { source := x.specimen.source,
    symptomOnset := x.specimen.symptomOnset,
    acuteConvalescent := x.specimen.acuteConvalescent }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
