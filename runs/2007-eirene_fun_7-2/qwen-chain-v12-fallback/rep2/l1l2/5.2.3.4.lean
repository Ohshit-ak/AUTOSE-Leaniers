import ContractForge
open ContractForge

-- 5.2.3.4: 5.2.3.4 When switched off, the radio shall retain any numbers which are stored at the time the radio is switched off. (M) Switch radio MMI on/off

-- L0 spec

structure Input where
  numbersStored : List Nat
  switchedOn    : Bool
  deriving DecidableEq, Repr

structure Output where
  numbersStored : List Nat
  switchedOn    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.switchedOn = false
  post := fun i o => o.numbersStored = i.numbersStored.filter (fun n => n ≠ 0) ∧
                     o.switchedOn = i.switchedOn

example : Spec.pre { numbersStored := [5, 10, 15], switchedOn := false } ∧
          Spec.post { numbersStored := [5, 10, 15], switchedOn := false }
                    { numbersStored := [5, 10, 15], switchedOn := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { numbersStored := x.numbersStored.filter (fun n => n ≠ 0),
    switchedOn := x.switchedOn }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
