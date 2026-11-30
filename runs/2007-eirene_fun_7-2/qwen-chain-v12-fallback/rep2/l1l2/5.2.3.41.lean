import ContractForge
open ContractForge

-- 5.2.3.41: 5.2.3.41 It should be possible for the driver to store and overwrite numbers and their details in the Cab radio. (O) Invoke supplementary services

-- L0 spec

structure Input where
  number   : Nat
  details  : String
  overwrite : Bool
  stored   : Bool
  deriving DecidableEq, Repr

structure Output where
  stored  : Bool
  number  : Nat
  details : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.overwrite = true ∨ i.stored = false
  post := fun i o => (o.stored = true ↔
    (i.overwrite = true ∧ i.number = o.number ∧ i.details = o.details) ∨
    (i.stored = true ∧ o.number = i.number ∧ o.details = i.details))

example : Spec.pre { number := 5, details := "Service A", overwrite := true, stored := false } ∧
          Spec.post { number := 5, details := "Service A", overwrite := true, stored := false }
                    { stored := true, number := 5, details := "Service A" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { stored := x.overwrite = true ∨ x.stored = true,
    number := x.number,
    details := x.details }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
