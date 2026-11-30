import ContractForge
open ContractForge

-- 3./I5: The VSP will send the collected claim forms monthly and send it to MSIU field office.

-- L0 spec

structure Input where
  claims : List String
  monthly : Bool
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  count     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.Nodup
  post := fun i o => (o.processed = true ↔ i.monthly) ∧
                     (o.count = i.claims.length)

example : Spec.pre { claims := ["claim1", "claim2"], monthly := true } ∧
          Spec.post { claims := ["claim1", "claim2"], monthly := true }
                    { processed := true, count := 2 } := by
  unfold Spec; decide

example : Spec.pre { claims := ["claim1", "claim2"], monthly := false } ∧
          Spec.post { claims := ["claim1", "claim2"], monthly := false }
                    { processed := false, count := 2 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processed := decide (x.monthly),
    count := x.claims.length }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
