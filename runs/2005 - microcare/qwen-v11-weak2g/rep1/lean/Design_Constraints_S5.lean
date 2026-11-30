import ContractForge
open ContractForge

-- Design Constraints/S5: On capture of any duplicate name the system will give a warning message to have the duplicate name or to change the name.
-- compiles: True · rejects_bad_example: None · checked: True

structure Name where
  value : String
  deriving DecidableEq, Repr

structure Input where
  names : List Name
  deriving DecidableEq, Repr

structure Output where
  warning : Bool
  newNames : List Name
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.names.Nodup
  post := fun i o => o.warning = true ↔
    ∃ n1 ∈ i.names, ∃ n2 ∈ i.names, n1 ≠ n2 ∧ n1.value = n2.value ∧
    o.newNames = i.names.map (fun n => if n.value = n1.value then { value := n2.value } else n)

example : Spec.pre { names := [{ value := "Alice" }, { value := "Bob" }] } ∧ Spec.post { names := [{ value := "Alice" }, { value := "Bob" }] } { warning := false, newNames := [{ value := "Alice" }, { value := "Bob" }] } := by
  unfold Spec; decide
