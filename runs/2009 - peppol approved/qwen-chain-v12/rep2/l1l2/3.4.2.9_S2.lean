import ContractForge
open ContractForge

-- 3.4.2.9/S2: Specifically, contracting authorities must provide a way to receive electronic tenders and ensure those electronic tenders are not accessed until the prescribed time for opening them.

-- L0 spec

structure Input where
  tenders : List String
  prescribedTime : Nat
  deriving DecidableEq, Repr

structure Output where
  tenders : List String
  accessed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tenders.Nodup
  post := fun i o => (o.accessed = true ↔ i.prescribedTime = 0) ∧
                     (o.accessed = false ↔ i.prescribedTime > 0)

example : Spec.pre { tenders := ["tender1", "tender2"], prescribedTime := 5 } ∧ Spec.post { tenders := ["tender1", "tender2"], prescribedTime := 5 } { tenders := ["tender1", "tender2"], accessed := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { tenders := x.tenders,
    accessed := decide (x.prescribedTime = 0) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
