import ContractForge
open ContractForge

-- 3.13.1/S1: The user can delete an existing entry by selecting it and then by clicking delete entry.

-- L0 spec

structure Entry where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  selected : Option Nat
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o =>
    (o.deleted = true ↔
      ∃ e ∈ i.entries, e.id = i.selected.getD 0) ∧
    o.entries.Nodup ∧
    o.entries.length = i.entries.length - 1

example : Spec.pre { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }],
                     selected := some 2 } ∧
          Spec.post { entries := [{ id := 1, name := "entry1" }, { id := 2, name := "entry2" }],
                      selected := some 2 } { entries := [{ id := 1, name := "entry1" }], deleted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { entries := x.entries.filter (fun e => e.id ≠ x.selected.getD 0),
    deleted := decide (∃ e ∈ x.entries, e.id = x.selected.getD 0) }
