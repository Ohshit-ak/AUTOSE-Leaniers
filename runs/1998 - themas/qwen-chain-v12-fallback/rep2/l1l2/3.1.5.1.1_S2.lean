import ContractForge
open ContractForge

-- 3.1.5.1.1/S2: The THEMAS system shall limit the number of heating or cooling units t hat may be running simultaneously.

-- L0 spec

structure Input where
  runningUnits : List Nat
  maxUnits     : Nat
  deriving DecidableEq, Repr

structure Output where
  runningUnits : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits.Nodup ∧ i.runningUnits.length ≤ i.maxUnits
  post := fun i o => o.runningUnits = i.runningUnits.filter (fun u => u < i.maxUnits)

example : Spec.pre { runningUnits := [1, 2, 3], maxUnits := 5 } ∧
          Spec.post { runningUnits := [1, 2, 3], maxUnits := 5 }
                    { runningUnits := [1, 2, 3] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { runningUnits := x.runningUnits.filter (fun u => u < x.maxUnits) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
