import ContractForge
open ContractForge

-- Design Constraints/S3#2: On capture of any duplicate name the system will give a warning message to have the duplicate name or to change the name.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  names : List String
  deriving DecidableEq, Repr

structure Output where
  warning : Bool
  newNames : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.names.Nodup
  post := fun i o => (o.warning = true ↔ i.names.contains (i.names.filter (fun n => n ≠ "")))
                    ∧ o.newNames = i.names.filter (fun n => n ≠ "")

example : Spec.pre { names := ["prod1", "prod2", "prod3"] } ∧
          Spec.post { names := ["prod1", "prod2", "prod3"] }
                     { warning := false, newNames := ["prod1", "prod2", "prod3"] } := by
  unfold Spec; decide

example : Spec.pre { names := ["prod1", "prod2", "prod1"] } ∧
          Spec.post { names := ["prod1", "prod2", "prod1"] }
                     { warning := true, newNames := ["prod1", "prod2", ""] } := by
  unfold Spec; decide
