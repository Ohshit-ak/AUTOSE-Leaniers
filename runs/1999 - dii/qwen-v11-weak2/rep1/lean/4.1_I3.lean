import ContractForge
open ContractForge

-- 4.1/I3: In the fixed (static) mode of operation (base or data processing megacenter), the data management services shall have the capability of being tuned by on-site personnel to adjust for varying workloads and sizes of associated databases. These workloads and databases are expected to change more frequently and to a greater extent than for processing associated with deployed units
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  workload  : Nat
  databaseSize : Nat
  thresholdWorkload : Nat
  thresholdDatabaseSize : Nat
  deriving DecidableEq, Repr

structure Output where
  tuned : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.workload ∧ 0 < i.databaseSize
  post := fun i o => (o.tuned = true ↔
    (i.workload ≥ i.thresholdWorkload ∧ i.databaseSize ≥ i.thresholdDatabaseSize)) ∧
    (o.tuned = false ↔
    (i.workload < i.thresholdWorkload ∨ i.databaseSize < i.thresholdDatabaseSize))

example : Spec.pre { workload := 500, databaseSize := 500000, thresholdWorkload := 1000, thresholdDatabaseSize := 1000000 } ∧
          Spec.post { workload := 500, databaseSize := 500000, thresholdWorkload := 1000, thresholdDatabaseSize := 1000000 }
                    { tuned := false } := by
  unfold Spec; decide
