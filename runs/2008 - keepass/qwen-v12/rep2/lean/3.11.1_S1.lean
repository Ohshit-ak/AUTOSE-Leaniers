import ContractForge
open ContractForge

-- 3.11.1/S1: The user can modify the context of an entry he already has added.
-- compiles: True · rejects_bad_example: True · checked: True

structure Entry where
  description : String
  context     : String
  index       : Nat
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  index   : Nat
  newContext : String
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.index < i.entries.length
  post := fun i o => o.entries = i.entries.map (fun e => if e.index = i.index then { e with context := i.newContext } else e)

example : Spec.pre { entries := [{ description := "entry1", context := "context1", index := 0 }, { description := "entry2", context := "context2", index := 1 }], index := 1, newContext := "new context" } ∧ Spec.post { entries := [{ description := "entry1", context := "context1", index := 0 }, { description := "entry2", context := "context2", index := 1 }], index := 1, newContext := "new context" } { entries := [{ description := "entry1", context := "context1", index := 0 }, { description := "entry2", context := "new context", index := 1 }] } := by
  unfold Spec; decide
