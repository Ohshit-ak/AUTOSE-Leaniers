import ContractForge
open ContractForge

-- 7.2.3.13: 7.2.3.13 It shall be possible for the user to store and/or overwrite numbers and their details in the radio. (M) Computer interface

-- L0 spec

structure Input where
  number  : Nat
  details : String
  deriving DecidableEq, Repr

structure Output where
  stored  : Bool
  number  : Nat
  details : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.stored = true ∧
                     (o.number = i.number ∨ (o.number ≠ i.number ∧ o.number = i.number)) ∧
                     o.details = i.details

example : Spec.pre { number := 5, details := "details" } ∧
          Spec.post { number := 5, details := "details" }
                    { stored := true, number := 5, details := "details" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { stored := true,
    number := x.number,
    details := x.details }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
