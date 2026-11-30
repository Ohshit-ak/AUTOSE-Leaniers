import ContractForge
open ContractForge

-- 3.12.1/S1: The user can create an exact copy of an entry.
-- compiles: True · rejects_bad_example: True · checked: True

structure Entry where
  id    : Nat
  name  : String
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  id      : Nat
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entries.Nodup
  post := fun i o => o.entries = i.entries ++ [{ id := i.id, name := "", value := 0 }]

example : Spec.pre { entries := [{ id := 1, name := "A", value := 5 }], id := 1 } ∧
          Spec.post { entries := [{ id := 1, name := "A", value := 5 }], id := 1 }
                     { entries := [{ id := 1, name := "A", value := 5 }, { id := 1, name := "", value := 0 }] } := by
  unfold Spec; decide
