import ContractForge
open ContractForge

-- 3.12.1/S1: The user can create an exact copy of an entry.
-- compiles: True · rejects_bad_example: None · checked: True

structure Entry where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entries.Nodup
  post := fun i o => o.entries.length = i.entries.length + 1 ∧
                     ∃ e ∈ i.entries, o.entries = i.entries ++ [e]

example : Spec.pre { entries := [{ id := 1, name := "entry1" }] } ∧
          Spec.post { entries := [{ id := 1, name := "entry1" }] }
                    { entries := [{ id := 1, name := "entry1" }, { id := 1, name := "entry1" }] } := by
  unfold Spec; decide
