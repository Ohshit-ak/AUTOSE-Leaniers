import ContractForge
open ContractForge

-- 4.4.1.2: Information received shall not influence the traction unit(s) with in-operative cabs.
-- compiles: True · rejects_bad_example: None · checked: False

structure TractionUnit where
  cabStatus : Bool
  deriving DecidableEq, Repr

structure Input where
  units : List TractionUnit
  newInfo : String
  deriving DecidableEq, Repr

structure Output where
  units : List TractionUnit
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newInfo ≠ ""
  post := fun i o => o.units = i.units ∧
                     (∀ u ∈ o.units, u.cabStatus ↔ u.cabStatus)

example : Spec.pre { units := [{ cabStatus := true }, { cabStatus := false }],
                     newInfo := "new data" } ∧
          Spec.post { units := [{ cabStatus := true }, { cabStatus := false }],
                      newInfo := "new data" }
                    { units := [{ cabStatus := true }, { cabStatus := false }] } := by
  unfold Spec; decide
