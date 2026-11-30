import ContractForge
open ContractForge

-- 3.13.3/S1: REQ-17: An entry must be selected to be deleted

-- L0 spec

structure Entry where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  selected : Option Nat
  deriving DecidableEq, Repr

structure Output where
  deleted : Bool
  selected : Option Nat
  entries : List Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o => (o.deleted = true ↔ i.selected.isSome ∧
                      ∃ e ∈ i.entries, e.id = i.selected.getD 0 ∧
                      o.entries = i.entries.filter (fun e => e.id ≠ i.selected.getD 0)) ∧
                    (o.deleted = false ↔ i.selected.isSome ∧
                      ∀ e ∈ i.entries, e.id ≠ i.selected.getD 0)

example : Spec.pre { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }], selected := some 1 } ∧ Spec.post { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }], selected := some 1 } { deleted := true, selected := some 1, entries := [{ id := 2, name := "entry2" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  deleted : Bool
  found   : Option Entry
  entries : List Entry
  deriving DecidableEq, Repr

def DeleteEntryContract : Contract Input Mid where
  pre  := fun i => i.selected.isSome
  post := fun i m => (m.deleted = true ↔ i.selected.isSome ∧
                      ∃ e ∈ i.entries, e.id = i.selected.getD 0 ∧
                      m.found = some e ∧
                      m.entries = i.entries.filter (fun e' => e'.id ≠ i.selected.getD 0)) ∧
                    (m.deleted = false ↔ i.selected.isSome ∧
                      ∀ e ∈ i.entries, e.id ≠ i.selected.getD 0 ∧
                      m.found = none)

def PrepareOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.deleted = m.deleted) ∧
                     (o.selected = m.found.map (fun e => e.id)) ∧
                     (o.entries = m.entries)

theorem po1 : Contract.Compatible DeleteEntryContract PrepareOutputContract := by
  discharge_po1 [DeleteEntryContract, PrepareOutputContract, Spec]

theorem po2 : Contract.Refines (DeleteEntryContract.seq PrepareOutputContract) Spec := by
  discharge_po2 [DeleteEntryContract, PrepareOutputContract, Spec]

-- L2 DeleteEntryContract (success=False)

def DeleteEntryContractImpl (x : Input) : Mid :=
  { deleted := true,
    found := x.entries.find? (fun e => e.id = x.selected.getD 0),
    entries := x.entries.filter (fun e => e.id ≠ x.selected.getD 0) }

-- L2 PrepareOutputContract (success=True)

def PrepareOutputContractImpl (x : Mid) : Output :=
  { deleted := x.deleted,
    selected := x.found.map (fun e => e.id),
    entries := x.entries }

theorem PrepareOutputContractImpl_ok : PrepareOutputContract.Satisfies PrepareOutputContractImpl := by
  discharge_po3 [PrepareOutputContract, PrepareOutputContractImpl]
