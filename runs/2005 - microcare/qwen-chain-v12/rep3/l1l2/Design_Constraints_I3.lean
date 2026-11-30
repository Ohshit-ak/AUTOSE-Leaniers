import ContractForge
open ContractForge

-- Design Constraints/I3: Once created vouchers will not be edited or deleted but there will be a provision to with-hold any voucher number if the admin team decides to do for any reason.

-- L0 spec

structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  vouchers : List Voucher
  withheld : List Nat
  deriving DecidableEq, Repr

structure Output where
  vouchers : List Voucher
  withheld : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vouchers.Nodup ∧ i.withheld.Nodup
  post := fun i o => o.vouchers = i.vouchers.filter (fun v => v.number ∉ i.withheld) ∧
                     o.withheld = i.withheld

example : Spec.pre { vouchers := [], withheld := [3] } ∧ Spec.post { vouchers := [], withheld := [3] } { vouchers := [], withheld := [3] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { vouchers := x.vouchers.filter (fun v => v.number ∉ x.withheld),
    withheld := x.withheld }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
