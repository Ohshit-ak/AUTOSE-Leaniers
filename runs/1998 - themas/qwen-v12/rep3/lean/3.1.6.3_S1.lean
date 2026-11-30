import ContractForge
open ContractForge

-- 3.1.6.3/S1: This process shall recognize the values for the requested heating or cooling unit and the ON or OFF status that is being requested.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  heatingCoolingUnit : String
  status             : String
  deriving DecidableEq, Repr

structure Output where
  signalGenerated    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.heatingCoolingUnit ≠ "" ∧ i.status ∈ ["ON", "OFF"]
  post := fun i o => o.signalGenerated ↔
    (i.status = "ON" → i.heatingCoolingUnit = "heating") ∧
    (i.status = "OFF" → i.heatingCoolingUnit = "cooling")

example : Spec.pre { heatingCoolingUnit := "heating", status := "ON" } ∧
          Spec.post { heatingCoolingUnit := "heating", status := "ON" }
                    { signalGenerated := true } := by
  unfold Spec; decide
