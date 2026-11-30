import ContractForge
open ContractForge

-- 3.3.1/S2: But when it is time for the database to close or during his working on the database, he can save the changes made.

-- L0 spec

structure Input where
  changes : List String
  isOpen  : Bool
  deriving DecidableEq, Repr

structure Output where
  changesSaved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isOpen
  post := fun i o => o.changesSaved = true ↔
    (i.changes.length > 0 ∧
     (i.isOpen →
      -- Assume changes are saved successfully when the database is open
      ∃ savedChanges ∈ i.changes, savedChanges ≠ ""))

example : Spec.pre { changes := ["change1", "change2"], isOpen := true } ∧
         Spec.post { changes := ["change1", "change2"], isOpen := true }
                    { changesSaved := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { changesSaved := decide ((x.changes.length > 0 ∧
     (x.isOpen →
      
      ∃ savedChanges ∈ x.changes, savedChanges ≠ ""))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
