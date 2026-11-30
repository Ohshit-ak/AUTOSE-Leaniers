import ContractForge
open ContractForge

-- 3.1.1.3.1/S1: There shall be a maximum number of heating or cooling u nits that can be on at any given time.

-- L0 spec

structure Input where
  maxUnits : Nat
  unitStatus : List Bool
  deriving DecidableEq, Repr

structure Output where
  unitStatus : List Bool
  deriving DecidableEq, Repr

def ValidUnit (i : Input) (b : Bool) : Bool :=
  b = true

def Spec : Contract Input Output where
  pre  := fun i => i.maxUnits > 0 ∧ i.unitStatus.Nodup ∧ i.unitStatus.length ≤ i.maxUnits
  post := fun i o => o.unitStatus.length ≤ i.maxUnits ∧
                     (o.unitStatus = i.unitStatus.filter (ValidUnit i))

example : Spec.pre { maxUnits := 5, unitStatus := [] } ∧ Spec.post { maxUnits := 5, unitStatus := [] } { unitStatus := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { unitStatus := x.unitStatus.filter (ValidUnit x) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
