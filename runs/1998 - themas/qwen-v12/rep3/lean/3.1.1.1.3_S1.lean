import ContractForge
open ContractForge

-- 3.1.1.1.3/S1: The THEMAS system shall use the information contained in the initialization data file to determine which heating and cooling units are part of the THEMAS system.
-- compiles: True · rejects_bad_example: True · checked: True

structure UnitDefinition where
  unitId : Nat
  type   : String
  deriving DecidableEq, Repr

structure Input where
  initData : List UnitDefinition
  deriving DecidableEq, Repr

structure Output where
  units : List UnitDefinition
  deriving DecidableEq, Repr

-- IMPL: The system reads the initialization data file and determines which units are heating or cooling units.
def Spec : Contract Input Output where
  pre  := fun i => i.initData.Nodup
  post := fun i o => o.units = i.initData.filter (fun u => u.type = "heating" ∨ u.type = "cooling")

example : Spec.pre { initData := [{ unitId := 1, type := "heating" },
                                   { unitId := 2, type := "cooling" },
                                   { unitId := 3, type := "heating" }] } ∧
          Spec.post { initData := [{ unitId := 1, type := "heating" },
                                   { unitId := 2, type := "cooling" },
                                   { unitId := 3, type := "heating" }] }
                    { units := [{ unitId := 1, type := "heating" },
                                { unitId := 2, type := "cooling" },
                                { unitId := 3, type := "heating" }] } := by
  unfold Spec; decide
