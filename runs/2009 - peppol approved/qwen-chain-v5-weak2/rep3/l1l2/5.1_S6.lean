import ContractForge
open ContractForge

-- 5.1/S6: The VCD should encompass this change.

-- L0 spec

structure Change where
  name   : String
  value  : Nat
  deriving DecidableEq, Repr

structure Input where
  vcd : List Change
  deriving DecidableEq, Repr

structure Output where
  vcd : List Change
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcd.length > 0
  post := fun i o => o.vcd.length = i.vcd.length ∧
                     ∀ c ∈ i.vcd, c ∈ o.vcd ∧
                     (c.name = c.name ∧ c.value = c.value)

example : Spec.pre { vcd := [{ name := "FeatureA", value := 100 },
                             { name := "FeatureB", value := 200 }] } ∧
          Spec.post { vcd := [{ name := "FeatureA", value := 100 },
                              { name := "FeatureB", value := 200 }] }
                    { vcd := [{ name := "FeatureA", value := 100 },
                              { name := "FeatureB", value := 200 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { vcd := x.vcd }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
