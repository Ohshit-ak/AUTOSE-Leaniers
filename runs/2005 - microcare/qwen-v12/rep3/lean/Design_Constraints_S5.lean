import ContractForge
open ContractForge

-- Design Constraints/S5: On capture of any duplicate name the system will give a warning message to have the duplicate name or to change the name.
-- compiles: False · rejects_bad_example: None · checked: False

structure Name where
  value : String
  deriving DecidableEq, Repr

structure Input where
  names : List Name
  deriving DecidableEq, Repr

structure Output where
  warning : Bool
  names   : List Name
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.names.Nodup
  post := fun i o => (o.warning = true ↔
    ∃ n1 n2 ∈ i.names, n1.value = n2.value ∧ n1 ≠ n2) ∧
    o.names = i.names

example : Spec.pre { names := [{ value := "John" }, { value := "Doe" }] } ∧
          Spec.post { names := [{ value := "John" }, { value := "Doe" }] }
                    { warning := false, names := [{ value := "John" }, { value := "Doe" }] } := by
  unfold Spec; decide

example : Spec.pre { names := [{ value := "John" }, { value := "John" }] } ∧
          Spec.post { names := [{ value := "John" }, { value := "John" }] }
                    { warning := true, names := [{ value := "John" }, { value := "John" }] } := by
  unfold Spec; decide
