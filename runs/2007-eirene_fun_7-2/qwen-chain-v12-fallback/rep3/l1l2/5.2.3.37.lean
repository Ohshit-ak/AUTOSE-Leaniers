import ContractForge
open ContractForge

-- 5.2.3.37: 5.2.3.37 There shall be a fixed relationship between the telephone numbers of radios installed in the locomotive/coach and the stock number, which shall remain even if the radio is changed. (M)

-- L0 spec

structure Radio where
  telephoneNumber : Nat
  stockNumber     : Nat
  deriving DecidableEq, Repr

structure Input where
  radios : List Radio
  deriving DecidableEq, Repr

structure Output where
  radios : List Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radios.Nodup
  post := fun i o => o.radios.length = i.radios.length ∧
                     ∀ r ∈ i.radios, ∃ r' ∈ o.radios, r'.telephoneNumber = r.telephoneNumber ∧ r'.stockNumber = r.stockNumber

example : Spec.pre { radios := [{ telephoneNumber := 123, stockNumber := 456 },
                                 { telephoneNumber := 789, stockNumber := 567 }] } ∧
          Spec.post { radios := [{ telephoneNumber := 123, stockNumber := 456 },
                                  { telephoneNumber := 789, stockNumber := 567 }] }
                    { radios := [{ telephoneNumber := 123, stockNumber := 456 },
                                 { telephoneNumber := 789, stockNumber := 567 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { radios := x.radios }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
