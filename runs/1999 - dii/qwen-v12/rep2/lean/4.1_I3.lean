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
  settings  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => 
    o.workload  = i.workload  ∧
    o.databaseSize = i.databaseSize ∧
    o.settings = i.workload + i.databaseSize

example : Spec.pre { workload := 100, databaseSize := 500 } ∧
          Spec.post { workload := 100, databaseSize := 500 }
                    { workload := 100, databaseSize := 500, settings := 600 } := by
  unfold Spec; decide
