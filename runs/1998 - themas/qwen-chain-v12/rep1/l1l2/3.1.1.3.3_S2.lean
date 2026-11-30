import ContractForge
open ContractForge

-- 3.1.1.3.3/S2: The maximum number of concurrently running units shall be read from the initialization file and stored in the THEMAS system.

-- L0 spec

structure UnitDefinition where
  id : Nat
  model : String
  deriving DecidableEq, Repr

structure Input where
  maxConcurrentUnits : Nat
  unitDefinitions : List UnitDefinition
  deriving DecidableEq, Repr

structure Output where
  maxConcurrentUnits : Nat
  unitDefinitions : List UnitDefinition
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.maxConcurrentUnits
  post := fun i o => o.maxConcurrentUnits = i.maxConcurrentUnits ∧
                     o.unitDefinitions = i.unitDefinitions

example : Spec.pre { maxConcurrentUnits := 5, unitDefinitions := [{ id := 1, model := "A1" }, { id := 2, model := "B2" }] } ∧
          Spec.post { maxConcurrentUnits := 5, unitDefinitions := [{ id := 1, model := "A1" }, { id := 2, model := "B2" }] }
                    { maxConcurrentUnits := 5, unitDefinitions := [{ id := 1, model := "A1" }, { id := 2, model := "B2" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { maxConcurrentUnits := x.maxConcurrentUnits,
    unitDefinitions := x.unitDefinitions }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
