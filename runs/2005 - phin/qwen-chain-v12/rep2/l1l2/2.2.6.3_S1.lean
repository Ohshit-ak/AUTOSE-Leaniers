import ContractForge
open ContractForge

-- 2.2.6.3/S1: Systems supporting OM must be able to store data about the specimens/samples that are collected for laboratory testing.

-- L0 spec

structure Specimen where
  id          : Nat
  patientName : String
  collectionDate : String
  testResults : Option String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup
  post := fun i o => o.specimens = i.specimens ∧
                     ∀ s ∈ o.specimens, s.testResults.isSome ↔ s.testResults.isSome

example : Spec.pre { specimens := [{ id := 1, patientName := "Alice", collectionDate := "2023-10-01", testResults := some "Positive" },
                                    { id := 2, patientName := "Bob", collectionDate := "2023-10-02", testResults := none }] } ∧
          Spec.post { specimens := [{ id := 1, patientName := "Alice", collectionDate := "2023-10-01", testResults := some "Positive" },
                                     { id := 2, patientName := "Bob", collectionDate := "2023-10-02", testResults := none }] }
                    { specimens := [{ id := 1, patientName := "Alice", collectionDate := "2023-10-01", testResults := some "Positive" },
                                    { id := 2, patientName := "Bob", collectionDate := "2023-10-02", testResults := none }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { specimens := x.specimens }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
