import ContractForge
open ContractForge

-- 3.13.3/S1: REQ-17: An entry must be selected to be deleted
-- compiles: True · rejects_bad_example: True · checked: True

structure Entry where
  id : Nat
  data : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  selected : Option Nat
  deriving DecidableEq, Repr

structure Output where
  deleted : Bool
  entries : List Entry
  selected : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o => o.deleted = true ∧
                     (o.entries = i.entries.filter (fun e => e.id ≠ i.selected.getD 0) ∧
                      o.selected = none)

example : Spec.pre { entries := [{ id := 1, data := "entry1" }, { id := 2, data := "entry2" }],
                     selected := some 1 } ∧
          Spec.post { entries := [{ id := 1, data := "entry1" }, { id := 2, data := "entry2" }],
                      selected := some 1 }
                    { deleted := true, entries := [{ id := 2, data := "entry2" }], selected := none } := by
  unfold Spec; decide
