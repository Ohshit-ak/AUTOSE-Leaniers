import ContractForge
open ContractForge

-- 4.1/I3: In the fixed (static) mode of operation (base or data processing megacenter), the data management services shall have the capability of being tuned by on-site personnel to adjust for varying workloads and sizes of associated databases. These workloads and databases are expected to change more frequently and to a greater extent than for processing associated with deployed units
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  workload  : Nat
  databaseSize : Nat
  deriving DecidableEq, Repr

structure Output where
  workload  : Nat
  databaseSize : Nat
  tuningApplied : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.workload > 0 ∧ i.databaseSize > 0
  post := fun i o => o.workload = i.workload ∧ o.databaseSize = i.databaseSize ∧
                     (o.tuningApplied = true ↔ i.workload > 100 ∨ i.databaseSize > 10000)

example : Spec.pre { workload := 200, databaseSize := 5000 } ∧
          Spec.post { workload := 200, databaseSize := 5000 }
                    { workload := 200, databaseSize := 5000, tuningApplied := true } := by
  unfold Spec; decide
