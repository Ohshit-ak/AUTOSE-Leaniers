import ContractForge
open ContractForge

-- 7.2.3.13: 7.2.3.13 It shall be possible for the user to store and/or overwrite numbers and their details in the radio. (M) Computer interface

-- L0 spec

structure Input where
  number   : Nat
  details  : String
  radio    : String
  deriving DecidableEq, Repr

structure Output where
  radio    : String
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radio ≠ ""
  post := fun i o => (o.accepted = true ↔ i.radio ≠ "" ∧
                      (i.number = 0 → o.radio = i.radio) ∧
                      (i.number ≠ 0 → o.radio = i.radio))

example : Spec.pre { number := 5, details := "details", radio := "radio123" } ∧
          Spec.post { number := 5, details := "details", radio := "radio123" }
                    { accepted := true, radio := "radio123" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { radio := x.radio, accepted := x.radio ≠ "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
