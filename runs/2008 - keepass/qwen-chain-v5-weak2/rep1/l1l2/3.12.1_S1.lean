import ContractForge
open ContractForge

-- 3.12.1/S1: The user can create an exact copy of an entry.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { entries := x.entries ++ [x.entries.head] }
