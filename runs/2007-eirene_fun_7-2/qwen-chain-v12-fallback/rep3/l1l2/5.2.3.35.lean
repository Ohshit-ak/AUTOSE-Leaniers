import ContractForge
open ContractForge

-- 5.2.3.35: 5.2.3.35 The functional number of other on-train users who may be addressed through the Cab radio via the on-train bus shall be registered/deregistered automatically at the same time as the registration/deregistration of the drivers functional number. (M)

-- L0 spec

structure Input where
  driversNumber : Nat
  otherNumbers  : List Nat
  deriving DecidableEq, Repr

structure Output where
  driversNumber : Nat
  otherNumbers  : List Nat
  deriving DecidableEq, Repr

-- IMPL: Simultaneous registration/deregistration of driver and other numbers

def Spec : Contract Input Output where
  pre  := fun i => i.driversNumber ∈ i.otherNumbers
  post := fun i o => (o.driversNumber = i.driversNumber ∧
                      o.otherNumbers = i.otherNumbers) ∨
                     (o.driversNumber = i.driversNumber + 1 ∧
                      o.otherNumbers = i.otherNumbers) ∨
                     (o.driversNumber = i.driversNumber - 1 ∧
                      o.otherNumbers = i.otherNumbers)

example : Spec.pre { driversNumber := 10, otherNumbers := [9, 10, 11] } ∧
          Spec.post { driversNumber := 10, otherNumbers := [9, 10, 11] }
                    { driversNumber := 10, otherNumbers := [9, 10, 11] } := by
  unfold Spec; decide

example : Spec.pre { driversNumber := 10, otherNumbers := [9, 10, 11] } ∧
          Spec.post { driversNumber := 10, otherNumbers := [9, 10, 11] }
                    { driversNumber := 11, otherNumbers := [9, 10, 11] } := by
  unfold Spec; decide

example : Spec.pre { driversNumber := 10, otherNumbers := [9, 10, 11] } ∧
          Spec.post { driversNumber := 10, otherNumbers := [9, 10, 11] }
                    { driversNumber := 9, otherNumbers := [9, 10, 11] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { driversNumber := if x.driversNumber ∈ x.otherNumbers then x.driversNumber else
                      if x.driversNumber + 1 ∈ x.otherNumbers then x.driversNumber + 1 else
                      if x.driversNumber - 1 ∈ x.otherNumbers then x.driversNumber - 1 else x.driversNumber,
    otherNumbers := x.otherNumbers }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
