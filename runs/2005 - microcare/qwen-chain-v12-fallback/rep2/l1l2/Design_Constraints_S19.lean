import ContractForge
open ContractForge

-- Design Constraints/S19: Cumulative Total Amount will show in Report footer for the previous payment done.

-- L0 spec

structure PaymentRecord where
  amount : Nat
  deriving DecidableEq, Repr

structure Report where
  footer : Nat
  deriving DecidableEq, Repr

structure Input where
  previousPayments : List PaymentRecord
  deriving DecidableEq, Repr

structure Output where
  footer : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.previousPayments.Nodup
  post := fun i o => o.footer = (i.previousPayments.map (·.amount)).sum

example : Spec.pre { previousPayments := [{ amount := 100 }, { amount := 200 }] } ∧
          Spec.post { previousPayments := [{ amount := 100 }, { amount := 200 }] }
                    { footer := 300 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { footer := (x.previousPayments.map (·.amount)).sum }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
