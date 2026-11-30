import ContractForge
open ContractForge

-- 2.2.6.3.a/S1: Clinical specimen data should include information about the specimen source/site from which the specimen was taken, symptom date of onset, and whether the sample is acute or convalescent.

-- L0 spec

structure Specimen where
  source  : String
  symptomDate : Nat
  isAcute : Bool
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup
  post := fun i o => o.specimens.length = i.specimens.length ∧
                     ∀ s ∈ o.specimens, s.source ≠ "" ∧
                     s.symptomDate > 0 ∧
                     s.isAcute

example : Spec.pre { specimens := [{ source := "nose", symptomDate := 5, isAcute := true }] } ∧
          Spec.post { specimens := [{ source := "nose", symptomDate := 5, isAcute := true }] }
                    { specimens := [{ source := "nose", symptomDate := 5, isAcute := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { specimens := x.specimens.filter (fun s => s.source ≠ "" ∧
                                             s.symptomDate > 0 ∧
                                             s.isAcute) }
