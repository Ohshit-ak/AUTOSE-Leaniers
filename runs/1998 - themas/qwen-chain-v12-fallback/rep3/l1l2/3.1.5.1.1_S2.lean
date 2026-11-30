import ContractForge
open ContractForge

-- 3.1.5.1.1/S2: The THEMAS system shall limit the number of heating or cooling units t hat may be running simultaneously.

-- L0 spec

structure Input where
  heatingUnits : List Nat
  coolingUnits : List Nat
  maxRunning  : Nat
  deriving DecidableEq, Repr

structure Output where
  heatingRunning : Nat
  coolingRunning : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.heatingUnits.Nodup ∧ i.coolingUnits.Nodup
  post := fun i o => (o.heatingRunning ≤ i.maxRunning) ∧
                     (o.coolingRunning ≤ i.maxRunning)

example : Spec.pre { heatingUnits := [1, 2, 3], coolingUnits := [4, 5, 6], maxRunning := 5 } ∧
          Spec.post { heatingUnits := [1, 2, 3], coolingUnits := [4, 5, 6], maxRunning := 5 }
                     { heatingRunning := 3, coolingRunning := 3 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { heatingRunning := List.length x.heatingUnits.minSuffix fun u => u = 0,
    coolingRunning := List.length x.coolingUnits.minSuffix fun u => u = 0 }
