import ContractForge
open ContractForge

-- 3.13.3/S1: REQ-17: An entry must be selected to be deleted
-- compiles: True · rejects_bad_example: None · checked: True

structure Entry where
  id   : Nat
  data : String
  deriving DecidableEq, Repr

structure Input where
  entries    : List Entry
  selectedId : Option Nat
  deriving DecidableEq, Repr

structure Output where
  deletedId : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedId.isSome
  post := fun i o => o.deletedId = i.selectedId

example : Spec.pre { entries := [{ id := 1, data := "entry1" }, { id := 2, data := "entry2" }],
                     selectedId := some 1 } ∧
          Spec.post { entries := [{ id := 1, data := "entry1" }, { id := 2, data := "entry2" }],
                      selectedId := some 1 }
                    { deletedId := some 1 } := by
  unfold Spec; decide
