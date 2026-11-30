import ContractForge
open ContractForge

-- 2/I8: 2.8 System Security and Availability: Security of OM data includes the protection of data from corruption and access by unauthorized individuals, as well as the protection of the actual systems supporting OM from sabotage or other failure. A plan must be established for continuing activities when systems supporting OM are unavailable.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data : String
  systemState : Nat
  deriving DecidableEq, Repr

structure Output where
  dataIntegrity : Bool
  systemAvailability : Bool
  plan : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ "" ∧ 0 < i.systemState ∧ i.systemState ≤ 10
  post := fun i o => o.dataIntegrity = true ∧
                     o.systemAvailability = (i.systemState = 10) ∧
                     o.plan ≠ ""

example : Spec.pre { data := "OMdata", systemState := 10 } ∧
          Spec.post { data := "OMdata", systemState := 10 }
                    { dataIntegrity := true, systemAvailability := true, plan := "Continuity plan" } := by
  unfold Spec; decide
