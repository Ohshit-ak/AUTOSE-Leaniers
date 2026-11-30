import ContractForge
open ContractForge

-- 3.13.1/S1: The user can delete an existing entry by selecting it and then by clicking delete entry.
-- compiles: False · rejects_bad_example: None · checked: False

structure Entry where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  selected : Option Entry
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o => o.deleted = true ↔
    ∃ e ∈ i.entries, e = i.selected.getD None ∧
    o.entries = i.entries.filter (fun e' => e' ≠ e)

example : Spec.pre { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }],
                     selected := some { id := 1, name := "entry1" } } ∧
          Spec.post { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }],
                      selected := some { id := 1, name := "entry1" } }
                    { entries := [{ id := 2, name := "entry2" }], deleted := true } := by
  unfold Spec; decide
