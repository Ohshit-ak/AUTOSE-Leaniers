import ContractForge
open ContractForge

-- 1./S2: The created unique numbers are then printed out in the form of bar-codes, which will complement (or stuck on the voucher) the voucher.

-- L0 spec

structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  numbers : List Nat
  deriving DecidableEq, Repr

structure Output where
  barCodes : List Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.Nodup
  post := fun i o => o.barCodes.length = i.numbers.length ∧
                     (∀ n ∈ i.numbers, ∃ v ∈ o.barCodes, v.number = n)

example : Spec.pre { numbers := [12345, 67890] } ∧
          Spec.post { numbers := [12345, 67890] }
                    { barCodes := [{ number := 12345 }, { number := 67890 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { barCodes := x.numbers.map (fun n => { number := n })}

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
