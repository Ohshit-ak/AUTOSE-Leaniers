import ContractForge
open ContractForge

-- 1./S2: The created unique numbers are then printed out in the form of bar-codes, which will complement (or stuck on the voucher) the voucher.

-- L0 spec

structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  voucherNumber : Nat
  deriving DecidableEq, Repr

structure Output where
  barcodePrinted : Bool
  voucher        : Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.voucherNumber > 0
  post := fun i o => o.barcodePrinted = true ∧
                     o.voucher.number = i.voucherNumber

example : Spec.pre { voucherNumber := 12345 } ∧
          Spec.post { voucherNumber := 12345 }
                     { barcodePrinted := true, voucher := { number := 12345 } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { barcodePrinted := true,
    voucher := { number := x.voucherNumber } }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
