import ContractForge
open ContractForge

-- 3.3.1/S1: When a database is opened, the user can access his passwords, organize them into new groups and subgroups, delete and add entries and so much more.
-- compiles: True · rejects_bad_example: True · checked: True

structure Entry where
  name   : String
  group  : String
  subgroups : List String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deriving DecidableEq, Repr

def ValidEntry (e : Entry) : Bool :=
  e.group ≠ "" ∧ e.subgroups.Nodup

def Spec : Contract Input Output where
  pre  := fun i => i.entries.Nodup
  post := fun i o => o.entries = i.entries.filter ValidEntry ∧
                     (∀ e ∈ o.entries, ValidEntry e)

example : Spec.pre { entries := [] } ∧ Spec.post { entries := [] } { entries := [] } := by
  unfold Spec; decide
