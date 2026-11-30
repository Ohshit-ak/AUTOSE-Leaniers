import ContractForge
open ContractForge

-- 3.1.1.3.3/S2: The maximum number of concurrently running units shall be read from the initialization file and stored in the THEMAS system.
-- compiles: True · rejects_bad_example: True · checked: True

structure UnitDefinition where
  id : Nat
  model : String
  deriving DecidableEq, Repr

structure Input where
  maxConcurrentUnits : Nat
  unitDefinitions : List UnitDefinition
  deriving DecidableEq, Repr

structure Output where
  maxConcurrentUnits : Nat
  unitDefinitions : List UnitDefinition
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.maxConcurrentUnits
  post := fun i o => o.maxConcurrentUnits = i.maxConcurrentUnits ∧
                     o.unitDefinitions = i.unitDefinitions

example : Spec.pre { maxConcurrentUnits := 5, unitDefinitions := [{ id := 1, model := "A1" }, { id := 2, model := "B2" }] } ∧
          Spec.post { maxConcurrentUnits := 5, unitDefinitions := [{ id := 1, model := "A1" }, { id := 2, model := "B2" }] }
                    { maxConcurrentUnits := 5, unitDefinitions := [{ id := 1, model := "A1" }, { id := 2, model := "B2" }] } := by
  unfold Spec; decide
