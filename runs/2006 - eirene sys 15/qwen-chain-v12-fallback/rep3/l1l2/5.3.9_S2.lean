import ContractForge
open ContractForge

-- 5.3.9/S2: Each of the other cabs on the train will be contacted using its functional number (registered by the other drivers prior to the establishment of the call).

-- L0 spec

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  trainCabs : List FunctionalNumber
  callingCab : FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  contactedCabs : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callingCab.number ≠ 0
  post := fun i o => o.contactedCabs = i.trainCabs.filter (fun fn => fn.number ≠ i.callingCab.number)

example : Spec.pre { trainCabs := [{ number := 1 }, { number := 2 }, { number := 3 }],
                     callingCab := { number := 2 } } ∧
          Spec.post { trainCabs := [{ number := 1 }, { number := 2 }, { number := 3 }],
                      callingCab := { number := 2 } }
                    { contactedCabs := [{ number := 1 }, { number := 3 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { contactedCabs := x.trainCabs.filter (fun fn => fn.number ≠ x.callingCab.number) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
