import ContractForge
open ContractForge

-- Design Constraints/S3#2: On capture of any duplicate name the system will give a warning message to have the duplicate name or to change the name.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  names : List String
  deriving DecidableEq, Repr

structure Output where
  warning : Bool
  newNames : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.names.Nodup
  post := fun i o => o.warning = true ↔
    ∃ n ∈ i.names, i.names.count n > 1 ∧
    o.newNames = (i.names.filter (fun n' => i.names.count n' > 1)).map (fun n' => n')

example : Spec.pre { names := [] } ∧ Spec.post { names := [] } { warning := false, newNames := ["apple", "banana", "apple"] } := by
  unfold Spec; decide
