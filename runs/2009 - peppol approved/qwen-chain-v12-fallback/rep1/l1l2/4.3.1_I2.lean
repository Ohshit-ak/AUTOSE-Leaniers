import ContractForge
open ContractForge

-- 4.3.1/I2: flexibility to meet the dynamics of the organisational and legal changes and

-- L0 spec

structure Input where
  changes : List String
  deriving DecidableEq, Repr

structure Output where
  adjusted : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.changes.length > 0
  post := fun i o => o.adjusted.length = i.changes.length ∧
                     o.adjusted = i.changes

example : Spec.pre { changes := ["change1", "change2", "change3"] } ∧
          Spec.post { changes := ["change1", "change2", "change3"] }
                    { adjusted := ["change1", "change2", "change3"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { adjusted := x.changes }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
