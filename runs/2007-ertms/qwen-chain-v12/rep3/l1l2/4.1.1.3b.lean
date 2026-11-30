import ContractForge
open ContractForge

-- 4.1.1.3b: It shall also be possible, to allow the driver to change the adhesion conditions; in this case information from trackside has priority.

-- L0 spec

structure Input where
  adhesion : String
  tracksideAdhesion : String
  deriving DecidableEq, Repr

structure Output where
  adhesion : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.adhesion ≠ "" ∧ i.tracksideAdhesion ≠ ""
  post := fun i o => o.adhesion = i.tracksideAdhesion ∧
                     (i.tracksideAdhesion ≠ i.adhesion → o.adhesion = i.tracksideAdhesion)

example : Spec.pre { adhesion := "normal", tracksideAdhesion := "low" } ∧
          Spec.post { adhesion := "normal", tracksideAdhesion := "low" }
                    { adhesion := "low" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { adhesion := x.tracksideAdhesion }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
