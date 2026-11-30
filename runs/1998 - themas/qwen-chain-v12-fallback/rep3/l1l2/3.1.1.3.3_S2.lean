import ContractForge
open ContractForge

-- 3.1.1.3.3/S2: The maximum number of concurrently running units shall be read from the initialization file and stored in the THEMAS system.

-- L0 spec

structure UnitDefinition where
  unitId : Nat
  maxConcurrent : Nat
  deriving DecidableEq, Repr

structure Input where
  units : List UnitDefinition
  deriving DecidableEq, Repr

structure Output where
  maxConcurrentUnits : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.units.Nodup
  post := fun i o => o.maxConcurrentUnits = (i.units.map (fun u => u.maxConcurrent)).max?

example : Spec.pre { units := [{ unitId := 1, maxConcurrent := 5 },
                                { unitId := 2, maxConcurrent := 10 }] } ∧
          Spec.post { units := [{ unitId := 1, maxConcurrent := 5 },
                                { unitId := 2, maxConcurrent := 10 }] }
                    { maxConcurrentUnits := 10 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { maxConcurrentUnits := (x.units.map (fun u => u.maxConcurrent)).max? }
