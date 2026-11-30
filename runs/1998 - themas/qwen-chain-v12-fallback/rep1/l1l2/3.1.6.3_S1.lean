import ContractForge
open ContractForge

-- 3.1.6.3/S1: This process shall recognize the values for the requested heating or cooling unit and the ON or OFF status that is being requested.

-- L0 spec

structure Input where
  unitId : Nat
  isHeating : Bool
  isOn : Bool
  deriving DecidableEq, Repr

structure Output where
  signal : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.unitId ≠ 0 ∧ i.isHeating = true ∨ i.isHeating = false ∧ i.isOn = true ∨ i.isOn = false
  post := fun i o => 
    (o.signal = "H" ↔ i.isHeating ∧ i.isOn) ∧
    (o.signal = "C" ↔ ¬i.isHeating ∧ i.isOn) ∧
    (o.signal = "O" ↔ i.isOn = false)

example : Spec.pre { unitId := 1, isHeating := true, isOn := true } ∧
          Spec.post { unitId := 1, isHeating := true, isOn := true }
                    { signal := "H" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { signal := if x.isHeating ∧ x.isOn then "H" else if ¬x.isHeating ∧ x.isOn then "C" else if x.isOn = false then "O" else "X" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
