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
  pre  := fun i => i.names.length > 0
  post := fun i o =>
    (o.warning = true ↔ ∃ a ∈ i.names, ∃ b ∈ i.names, a ≠ b ∧ a = b) ∧
    o.newNames = i.names.map (fun n => if i.names.count n > 1 then "Duplicate" else n)

example : Spec.pre { names := ["apple", "banana", "apple", "cherry"] } ∧
          Spec.post { names := ["apple", "banana", "apple", "cherry"] }
                     { warning := true, newNames := ["apple", "banana", "Duplicate", "cherry"] } := by
  unfold Spec; decide
