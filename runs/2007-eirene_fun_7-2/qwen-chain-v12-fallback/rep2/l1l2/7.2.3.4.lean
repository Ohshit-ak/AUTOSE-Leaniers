import ContractForge
open ContractForge

-- 7.2.3.4: 7.2.3.4 When switched off, the radio shall retain any settings and numbers which are stored at the time the radio is switched off. (M) Select language

-- L0 spec

structure Input where
  settings : String
  numbers  : List Nat
  switchedOff : Bool
  deriving DecidableEq, Repr

structure Output where
  settings : String
  numbers  : List Nat
  switchedOff : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.switchedOff
  post := fun i o => (o.settings = i.settings ∧ o.numbers = i.numbers ∧ o.switchedOff = i.switchedOff) ∧
                     (o.switchedOff = true → o.settings = i.settings ∧ o.numbers = i.numbers)

example : Spec.pre { settings := "English", numbers := [123, 456], switchedOff := true } ∧
          Spec.post { settings := "English", numbers := [123, 456], switchedOff := true }
                    { settings := "English", numbers := [123, 456], switchedOff := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { settings := x.settings,
    numbers := x.numbers,
    switchedOff := x.switchedOff }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
