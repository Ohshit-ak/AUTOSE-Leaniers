import ContractForge
open ContractForge

-- 3.4.2.9/S2: Specifically, contracting authorities must provide a way to receive electronic tenders and ensure those electronic tenders are not accessed until the prescribed time for opening them.

-- L0 spec

structure Input where
  tenders : List String
  prescribedTime : Nat
  currentTimestamp : Nat
  deriving DecidableEq, Repr

structure Output where
  tendersReceived : List String
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentTimestamp = 0
  post := fun i o => (o.accepted = true ↔ i.currentTimestamp < i.prescribedTime) ∧
                     (o.accepted = true → o.tendersReceived = i.tenders) ∧
                     (o.accepted = false → o.tendersReceived = [])

example : Spec.pre { tenders := ["tender1", "tender2"], prescribedTime := 100, currentTimestamp := 0 } ∧
          Spec.post { tenders := ["tender1", "tender2"], prescribedTime := 100, currentTimestamp := 0 }
                    { accepted := true, tendersReceived := ["tender1", "tender2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { tendersReceived := if x.currentTimestamp < x.prescribedTime then x.tenders else [],
    accepted := decide (x.currentTimestamp < x.prescribedTime) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
