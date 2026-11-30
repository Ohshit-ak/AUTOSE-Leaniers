import ContractForge
open ContractForge

-- 3.13.3/S1: REQ-17: An entry must be selected to be deleted
-- compiles: True · rejects_bad_example: True · checked: True

structure Entry where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  selected : Option Nat
  deriving DecidableEq, Repr

structure Output where
  deleted : Bool
  selected : Option Nat
  entries : List Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o => (o.deleted = true ↔ i.selected.isSome ∧
                      ∃ e ∈ i.entries, e.id = i.selected.getD 0 ∧
                      o.entries = i.entries.filter (fun e => e.id ≠ i.selected.getD 0)) ∧
                    (o.deleted = false ↔ i.selected.isSome ∧
                      ∀ e ∈ i.entries, e.id ≠ i.selected.getD 0)

example : Spec.pre { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }], selected := some 1 } ∧ Spec.post { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }], selected := some 1 } { deleted := true, selected := some 1, entries := [{ id := 2, name := "entry2" }] } := by
  unfold Spec; decide
