import ContractForge
open ContractForge

-- 3.15.1/I3: The third method is to use the system-wide auto-type hot key so that KeePass can search all entries in the database for matching sequences.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { matchingEntries := x.database.filter (fun entry => 
    entry.toList.any (fun c => x.searchQuery.contains c)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
