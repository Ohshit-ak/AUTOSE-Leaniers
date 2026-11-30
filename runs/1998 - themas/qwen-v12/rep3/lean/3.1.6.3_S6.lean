import ContractForge
open ContractForge

-- 3.1.6.3/S6: This ev ent shall contain the identification of the heating or cooling unit whose status is being changed.
-- compiles: True · rejects_bad_example: True · checked: True

structure HeatingCoolingUnit where
  id : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  units : List HeatingCoolingUnit
  deriving DecidableEq, Repr

structure Output where
  identifiedUnit : HeatingCoolingUnit
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.units.length > 0
  post := fun i o => o.identifiedUnit ∈ i.units ∧
                     (o.identifiedUnit.status = "heating" ↔ ∃ u ∈ i.units, u.id = o.identifiedUnit.id ∧ u.status = "heating") ∧
                     (o.identifiedUnit.status = "cooling" ↔ ∃ u ∈ i.units, u.id = o.identifiedUnit.id ∧ u.status = "cooling")

example : Spec.pre { units := [{ id := 1, status := "heating" }, { id := 2, status := "cooling" }] } ∧
          Spec.post { units := [{ id := 1, status := "heating" }, { id := 2, status := "cooling" }] }
                    { identifiedUnit := { id := 1, status := "heating" } } := by
  unfold Spec; decide
