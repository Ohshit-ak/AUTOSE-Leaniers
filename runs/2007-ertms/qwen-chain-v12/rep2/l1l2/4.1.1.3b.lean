import ContractForge
open ContractForge

-- 4.1.1.3b: It shall also be possible, to allow the driver to change the adhesion conditions; in this case information from trackside has priority.

-- L0 spec

structure Input where
  adhesionConditions : String
  tracksideInfo      : String
  deriving DecidableEq, Repr

structure Output where
  adhesionConditions : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.adhesionConditions ≠ "" ∧ i.tracksideInfo ≠ ""
  post := fun i o => (o.adhesionConditions = i.adhesionConditions ↔ i.tracksideInfo = i.adhesionConditions) ∧
                     (o.adhesionConditions = i.tracksideInfo ↔ i.tracksideInfo ≠ i.adhesionConditions)

example : Spec.pre { adhesionConditions := "a", tracksideInfo := "good" } ∧ Spec.post { adhesionConditions := "a", tracksideInfo := "good" } { adhesionConditions := "good" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { adhesionConditions := if x.tracksideInfo = x.adhesionConditions then x.adhesionConditions else if x.tracksideInfo ≠ x.adhesionConditions then x.tracksideInfo else "default" }
