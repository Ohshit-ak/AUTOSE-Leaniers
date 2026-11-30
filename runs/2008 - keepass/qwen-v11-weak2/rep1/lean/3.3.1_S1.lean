import ContractForge
open ContractForge

-- 3.3.1/S1: When a database is opened, the user can access his passwords, organize them into new groups and subgroups, delete and add entries and so much more.
-- compiles: False · rejects_bad_example: None · checked: False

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
                     -- The user can access and organize passwords
                     -- Add, delete, and reorganize entries and groups
                     true

example : Spec.pre { groups := [{ name := "Group1", parent := none },
                                { name := "Group2", parent := some 0 }],
                    entries := [{ name := "Entry1", password := "pass1", group := 0 },
                                { name := "Entry2", password := "pass2", group := 1 }] } ∧
          Spec.post { groups := [{ name := "Group1", parent := none },
                                  { name := "Group2", parent := some 0 }],
                      entries := [{ name := "Entry1", password := "pass1", group := 0 },
                                  { name := "Entry2", password := "pass2", group := 1 }] }
                    { groups := [{ name := "Group1", parent := none },
                                 { name := "Group2", parent := some 0 }],
                      entries := [{ name := "Entry1", password := "pass1", group := 0 },
                                  { name := "Entry2", password := "pass2", group := 1 }] } := by
  unfold Spec; decide
