import ContractForge
open ContractForge

-- 3.13.3/S1: REQ-17: An entry must be selected to be deleted
-- compiles: False · rejects_bad_example: None · checked: False

structure Entry where
  id : Nat
  data : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  selected : Option Nat
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o => o.deleted = true ↔
    ∃ id ∈ i.selected.getD none, ∃ e ∈ i.entries, e.id = id ∧
    o.entries = i.entries.filter (fun e => e.id ≠ id)

example : Spec.pre { entries := [{ id := 1, data := "entry1" }, { id := 2, data := "entry2" }],
                     selected := some 1 } ∧
          Spec.post { entries := [{ id := 1, data := "entry1" }, { id := 2, data := "entry2" }],
                      selected := some 1 }
                    { entries := [{ id := 2, data := "entry2" }], deleted := true } := by
  unfold Spec; decide
