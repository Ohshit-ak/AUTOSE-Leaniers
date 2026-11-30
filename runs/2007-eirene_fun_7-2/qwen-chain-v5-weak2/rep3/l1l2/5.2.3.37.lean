import ContractForge
open ContractForge

-- 5.2.3.37: 5.2.3.37 There shall be a fixed relationship between the telephone numbers of radios installed in the locomotive/coach and the stock number, which shall remain even if the radio is changed. (M)

-- L0 spec

structure Radio where
  stockNumber : Nat
  telephoneNumber : Nat
  deriving DecidableEq, Repr

structure Input where
  radios : List Radio
  deriving DecidableEq, Repr

structure Output where
  radios : List Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radios.Nodup
  post := fun i o => o.radios.Nodup ∧
                     o.radios ≠ [] ∧
                     ∀ r ∈ o.radios, ∃ r' ∈ i.radios, r.stockNumber = r'.stockNumber ∧ r.telephoneNumber = r'.telephoneNumber ∧
                     (r = r' → r.telephoneNumber = r'.telephoneNumber)

example : Spec.pre { radios := [{ stockNumber := 1, telephoneNumber := 100 },
                                 { stockNumber := 2, telephoneNumber := 200 }] } ∧
          Spec.post { radios := [{ stockNumber := 1, telephoneNumber := 100 },
                                 { stockNumber := 2, telephoneNumber := 200 }] }
                    { radios := [{ stockNumber := 1, telephoneNumber := 100 },
                                 { stockNumber := 2, telephoneNumber := 200 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { radios := x.radios.filter (fun r => ∃ r' ∈ x.radios, r.stockNumber = r'.stockNumber ∧ r.telephoneNumber = r'.telephoneNumber ∧
                     (r = r' → r.telephoneNumber = r'.telephoneNumber)).map (fun r => r) }
