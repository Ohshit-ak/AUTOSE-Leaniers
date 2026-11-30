import ContractForge
open ContractForge

-- 3.1.5.1.3/S5: If the maximum number of heating or cooling units is not running, this process will generate a request to turn on the requested unit.

-- L0 spec

structure Input where
  maxUnits : Nat
  runningUnits : Nat
  unitToStart : Nat
  deriving DecidableEq, Repr

structure Output where
  requestGenerated : Bool
  unitsRunning : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits < i.maxUnits
  post := fun i o => o.requestGenerated = true ∧
                     (o.unitsRunning = i.runningUnits + 1 ↔ o.unitsRunning = i.runningUnits)

example : Spec.pre { maxUnits := 10, runningUnits := 8, unitToStart := 9 } ∧ Spec.post { maxUnits := 10, runningUnits := 8, unitToStart := 9 } { requestGenerated := true, unitsRunning := 0 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { requestGenerated := true,
    unitsRunning := x.runningUnits + 1 }
