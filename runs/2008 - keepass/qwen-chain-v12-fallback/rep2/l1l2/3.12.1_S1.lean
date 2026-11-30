import ContractForge
open ContractForge

-- 3.12.1/S1: The user can create an exact copy of an entry.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { entries := x.entries ++ [{ id := x.id, name := "", value := 0 }] }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
