import ContractForge
open ContractForge

-- 4.1/I1: Environmental Mode: This is the real-time operations that must react to varying degrees of readiness to full scale wartime operations such as crisis planning with the use of heterogeneous data types and sources, transfer capabilities, data management services.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  readiness : Nat
  crisisPlanning : Bool
  transferCapabilities : Bool
  dataManagement : Bool
  deriving DecidableEq, Repr

structure Output where
  environmentalMode : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.readiness > 0
  post := fun i o => o.environmentalMode = true ↔
    (i.crisisPlanning = true ∧
     i.transferCapabilities = true ∧
     i.dataManagement = true)

example : Spec.pre { readiness := 50, crisisPlanning := true,
                     transferCapabilities := true, dataManagement := true } ∧
          Spec.post { readiness := 50, crisisPlanning := true,
                      transferCapabilities := true, dataManagement := true }
                    { environmentalMode := true } := by
  unfold Spec; decide
