import ContractForge
open ContractForge

-- 3.1.1.1.3/S1: The THEMAS system shall use the information contained in the initialization data file to determine which heating and cooling units are part of the THEMAS system.

-- L0 spec

structure UnitDefinition where
  unitId : Nat
  type   : String
  deriving DecidableEq, Repr

structure Input where
  units : List UnitDefinition
  deriving DecidableEq, Repr

structure Output where
  heatingUnits : List UnitDefinition
  coolingUnits : List UnitDefinition
  deriving DecidableEq, Repr

-- IMPL: The system processes the initialization data file to determine which units are heating or cooling units.

def Spec : Contract Input Output where
  pre  := fun i => i.units.Nodup
  post := fun i o => o.heatingUnits.length + o.coolingUnits.length = i.units.length ∧
                     ∀ u ∈ i.units, (u.type = "heating" ↔ u ∈ o.heatingUnits) ∧
                     (u.type = "cooling" ↔ u ∈ o.coolingUnits)

example : Spec.pre { units := [{ unitId := 1, type := "heating" },
                               { unitId := 2, type := "cooling" },
                               { unitId := 3, type := "heating" }] } ∧
          Spec.post { units := [{ unitId := 1, type := "heating" },
                                 { unitId := 2, type := "cooling" },
                                 { unitId := 3, type := "heating" }] }
                    { heatingUnits := [{ unitId := 1, type := "heating" },
                                       { unitId := 3, type := "heating" }],
                      coolingUnits := [{ unitId := 2, type := "cooling" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { heatingUnits := x.units.filter (fun u => u.type = "heating"),
    coolingUnits := x.units.filter (fun u => u.type = "cooling") }
