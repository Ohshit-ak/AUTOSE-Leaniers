import ContractForge
open ContractForge

-- 4.1/I1: Environmental Mode: This is the real-time operations that must react to varying degrees of readiness to full scale wartime operations such as crisis planning with the use of heterogeneous data types and sources, transfer capabilities, data management services.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  readiness : Nat
  crisisPlan : String
  dataSources : List String
  transferCap : Nat
  dataMgmtServices : List String
  deriving DecidableEq, Repr

structure Output where
  mode : String
  readiness : Nat
  crisisPlan : String
  dataSources : List String
  transferCap : Nat
  dataMgmtServices : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.readiness ∧ i.readiness ≤ 100
  post := fun i o => o.mode = "Environmental" ∧
                     o.readiness = i.readiness ∧
                     o.crisisPlan = i.crisisPlan ∧
                     o.dataSources = i.dataSources ∧
                     o.transferCap = i.transferCap ∧
                     o.dataMgmtServices = i.dataMgmtServices

example : Spec.pre { readiness := 50, crisisPlan := "PlanX", dataSources := ["SensorA", "SensorB"],
                     transferCap := 100, dataMgmtServices := ["Service1", "Service2"] } ∧
          Spec.post { readiness := 50, crisisPlan := "PlanX", dataSources := ["SensorA", "SensorB"],
                      transferCap := 100, dataMgmtServices := ["Service1", "Service2"] }
                    { mode := "Environmental", readiness := 50, crisisPlan := "PlanX", dataSources := ["SensorA", "SensorB"],
                      transferCap := 100, dataMgmtServices := ["Service1", "Service2"] } := by
  unfold Spec; decide
