import ContractForge
open ContractForge

-- 3.3.1/S2: But when it is time for the database to close or during his working on the database, he can save the changes made.

-- L0 spec

structure Input where
  databaseOpen : Bool
  changesSaved : Bool
  deriving DecidableEq, Repr

structure Output where
  databaseOpen : Bool
  changesSaved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.databaseOpen = true
  post := fun i o => o.databaseOpen = i.databaseOpen ∧
                     o.changesSaved = i.changesSaved ∨
                     (i.databaseOpen = true ∧ o.databaseOpen = true)

example : Spec.pre { databaseOpen := true, changesSaved := false } ∧
          Spec.post { databaseOpen := true, changesSaved := false }
                    { databaseOpen := true, changesSaved := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { databaseOpen := x.databaseOpen,
    changesSaved := x.changesSaved ∨ (x.databaseOpen = true ∧ x.databaseOpen = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
