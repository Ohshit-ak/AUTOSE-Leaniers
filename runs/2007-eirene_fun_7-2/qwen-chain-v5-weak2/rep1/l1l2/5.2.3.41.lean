import ContractForge
open ContractForge

-- 5.2.3.41: 5.2.3.41 It should be possible for the driver to store and overwrite numbers and their details in the Cab radio. (O) Invoke supplementary services

-- L0 spec

structure Input where
  number  : Nat
  detail  : String
  existing : Option Nat
  deriving DecidableEq, Repr

structure Output where
  number  : Nat
  detail  : String
  existing : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.existing = some (i.number - 1) ∨ i.existing = none
  post := fun i o => (o.number = i.number ∧ o.detail = i.detail ∧ o.existing = i.existing) ∨
                      (o.number = i.existing.getD (i.number - 1) ∧ o.detail = "" ∧ o.existing = some (i.number - 1))

example : Spec.pre { number := 5, detail := "Radio service", existing := some 4 } ∧
          Spec.post { number := 5, detail := "Radio service", existing := some 4 }
                     { number := 5, detail := "Radio service", existing := some 4 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { number := x.number, detail := x.detail, existing := if x.existing = some (x.number - 1) then some (x.number - 1) else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
