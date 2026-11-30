import ContractForge
open ContractForge

-- 3.10.1/S1: The user can add a new entry on the database by clicking add entry on the main menu.

-- L0 spec

structure Input where
  entry : String
  deriving DecidableEq, Repr

structure Output where
  added : Bool
  entry : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entry ≠ ""
  post := fun i o => o.added = true ∧
                     (o.added = false → i.entry = o.entry)

example : Spec.pre { entry := "New entry" } ∧
          Spec.post { entry := "New entry" }
                    { added := true, entry := "New entry" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { added := true,
    entry := x.entry }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
