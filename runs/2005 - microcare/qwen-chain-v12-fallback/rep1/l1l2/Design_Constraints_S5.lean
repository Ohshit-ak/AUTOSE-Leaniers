import ContractForge
open ContractForge

-- Design Constraints/S5: On capture of any duplicate name the system will give a warning message to have the duplicate name or to change the name.

-- L0 spec

structure Name where
  value : String
  deriving DecidableEq, Repr

structure Input where
  names : List Name
  deriving DecidableEq, Repr

structure Output where
  warning : Bool
  names   : List Name
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.names.Nodup
  post := fun i o => o.warning = true ↔
    ∃ n1 ∈ i.names, ∃ n2 ∈ i.names, n1 ≠ n2 ∧ n1.value = n2.value

example : Spec.pre { names := [{ value := "John" }, { value := "Doe" }] } ∧ Spec.post { names := [{ value := "John" }, { value := "Doe" }] } { warning := false, names := [{ value := "John" }, { value := "Doe" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { warning := decide (∃ n1 ∈ x.names, ∃ n2 ∈ x.names, n1 ≠ n2 ∧ n1.value = n2.value),
    names := x.names }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
