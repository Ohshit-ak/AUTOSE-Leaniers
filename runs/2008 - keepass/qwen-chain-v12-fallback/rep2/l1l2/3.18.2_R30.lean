import ContractForge
open ContractForge

-- 3.18.2/R30: REQ-30: File formats only specify a low-level layout of stored data

-- L0 spec

structure Input where
  format : String
  data   : List String
  deriving DecidableEq, Repr

structure Output where
  format : String
  data   : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.format ≠ ""
  post := fun i o => i.format = o.format ∧ i.data = o.data

example : Spec.pre { format := "csv", data := ["name", "value"] } ∧
          Spec.post { format := "csv", data := ["name", "value"] }
                    { format := "csv", data := ["name", "value"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { format := x.format,
    data := x.data }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
