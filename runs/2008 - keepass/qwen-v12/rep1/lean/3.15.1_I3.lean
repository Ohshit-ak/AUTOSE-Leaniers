import ContractForge
open ContractForge

-- 3.15.1/I3: The third method is to use the system-wide auto-type hot key so that KeePass can search all entries in the database for matching sequences.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  database : List String
  searchQuery : String
  deriving DecidableEq, Repr

structure Output where
  matchingEntries : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.searchQuery ≠ ""
  post := fun i o => o.matchingEntries = i.database.filter (fun entry => 
    entry.toList.any (fun c => i.searchQuery.contains c))

example : Spec.pre { database := [], searchQuery := "e" } ∧ Spec.post { database := [], searchQuery := "e" } { matchingEntries := [] } := by
  unfold Spec; decide
