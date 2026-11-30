import ContractForge
open ContractForge

-- 2.2.1.1/S1: The Project Team must demonstrate mockups of UI changes to project stakeholders early in the development process.

-- L0 spec

structure Mockup where
  description : String
  changes     : List String
  stakeholders : List String
  deriving DecidableEq, Repr

structure Input where
  mockups : List Mockup
  deriving DecidableEq, Repr

structure Output where
  demonstrated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mockups.length > 0
  post := fun i o => o.demonstrated = true ↔
    ∃ m ∈ i.mockups, m.description ≠ "" ∧ m.changes.Nodup ∧ m.stakeholders.Nodup

example : Spec.pre { mockups := [{ description := "New login screen", changes := ["background color", "font size"], stakeholders := ["John", "Jane"] }] } ∧
          Spec.post { mockups := [{ description := "New login screen", changes := ["background color", "font size"], stakeholders := ["John", "Jane"] }] }
                    { demonstrated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { demonstrated := decide (∃ m ∈ x.mockups, m.description ≠ "" ∧ m.changes.Nodup ∧ m.stakeholders.Nodup) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
