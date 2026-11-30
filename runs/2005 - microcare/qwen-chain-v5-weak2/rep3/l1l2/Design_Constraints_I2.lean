import ContractForge
open ContractForge

-- Design Constraints/I2: The will be a provision to create a minimum quantity of vouchers at one time (such minimum numbers will be decided by the management team).

-- L0 spec

structure Input where
  quantity : Nat
  min_qty  : Nat
  deriving DecidableEq, Repr

structure Output where
  success  : Bool
  actual_qty : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.quantity ≥ i.min_qty
  post := fun i o => (o.success = true ↔ i.quantity = o.actual_qty) ∧
                     (o.success = false → o.actual_qty = 0)

example : Spec.pre { quantity := 100, min_qty := 50 } ∧
          Spec.post { quantity := 100, min_qty := 50 }
                    { success := true, actual_qty := 100 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := x.quantity = x.min_qty, actual_qty := if x.quantity = x.min_qty then x.quantity else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
