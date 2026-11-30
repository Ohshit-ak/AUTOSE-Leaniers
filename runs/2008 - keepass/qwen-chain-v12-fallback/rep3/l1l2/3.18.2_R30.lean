import ContractForge
open ContractForge

-- 3.18.2/R30: REQ-30: File formats only specify a low-level layout of stored data

-- L0 spec

structure Input where
  format : String
  deriving DecidableEq, Repr

structure Output where
  format : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.format ≠ ""
  post := fun i o => o.format = i.format

example : Spec.pre { format := "binary" } ∧
          Spec.post { format := "binary" } { format := "binary" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { format := x.format }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
