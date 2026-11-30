import ContractForge
open ContractForge

-- 3.3.1/S1: When a database is opened, the user can access his passwords, organize them into new groups and subgroups, delete and add entries and so much more.
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  name : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Entry where
  name : String
  password : String
  group : Nat
  deriving DecidableEq, Repr

structure Input where
  groups : List Group
  entries : List Entry
  deriving DecidableEq, Repr

structure Output where
  groups : List Group
  entries : List Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.groups = i.groups ∧
                     o.entries = i.entries ∧
                     (o.groups.length = i.groups.length ∧
                      o.entries.length = i.entries.length)

example : Spec.pre { groups := [{ name := "Group1", parent := none },
                                 { name := "Group2", parent := some 1 }],
                     entries := [{ name := "Entry1", password := "pass1", group := 1 },
                                 { name := "Entry2", password := "pass2", group := 2 }] } ∧
          Spec.post { groups := [{ name := "Group1", parent := none },
                                  { name := "Group2", parent := some 1 }],
                      entries := [{ name := "Entry1", password := "pass1", group := 1 },
                                  { name := "Entry2", password := "pass2", group := 2 }] }
                    { groups := [{ name := "Group1", parent := none },
                                 { name := "Group2", parent := some 1 }],
                      entries := [{ name := "Entry1", password := "pass1", group := 1 },
                                  { name := "Entry2", password := "pass2", group := 2 }] } := by
  unfold Spec; decide
