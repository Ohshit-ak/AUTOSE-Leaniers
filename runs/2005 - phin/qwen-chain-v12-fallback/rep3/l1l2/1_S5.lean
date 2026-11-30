import ContractForge
open ContractForge

-- 1/S5: The application should also allow for new objects to be defined and created during the course of an investigation.

-- L0 spec

structure Input where
  name   : String
  fields : List String
  deriving DecidableEq, Repr

structure Output where
  name   : String
  fields : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.fields.length > 0
  post := fun i o => o.name = i.name ∧ o.fields = i.fields

example : Spec.pre { name := "MyObject", fields := ["field1", "field2"] } ∧
          Spec.post { name := "MyObject", fields := ["field1", "field2"] }
                    { name := "MyObject", fields := ["field1", "field2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { name := x.name,
    fields := x.fields }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
