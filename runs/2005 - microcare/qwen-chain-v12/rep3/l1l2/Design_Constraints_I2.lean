import ContractForge
open ContractForge

-- Design Constraints/I2: The will be a provision to create a minimum quantity of vouchers at one time (such minimum numbers will be decided by the management team).

-- L0 spec

structure Input where
  minQuantity : Nat
  quantity    : Nat
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  created    : Nat
  failedAttempts : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.minQuantity ∧ i.quantity ≥ i.minQuantity
  post := fun i o => o.created = i.quantity ∧
                     o.failedAttempts = i.failedAttempts + (if i.quantity < i.minQuantity then 1 else 0)

example : Spec.pre { minQuantity := 10, quantity := 20, failedAttempts := 5 } ∧
          Spec.post { minQuantity := 10, quantity := 20, failedAttempts := 5 }
                    { created := 20, failedAttempts := 5 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { created := x.quantity,
    failedAttempts := x.failedAttempts + (if x.quantity < x.minQuantity then 1 else 0) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
