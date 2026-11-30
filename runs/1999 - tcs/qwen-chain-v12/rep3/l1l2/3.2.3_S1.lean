import ContractForge
open ContractForge

-- 3.2.3/S1: The TCS will have the functionality necessary to manage all aspects of payload product handling to include receiving, processing, displaying, and performing limited exploitation.

-- L0 spec

structure Input where
  payloadId : String
  status    : String
  deriving DecidableEq, Repr

structure Output where
  received  : Bool
  processed : Bool
  displayed : Bool
  exploited : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status = "received" ∨ i.status = "processed" ∨ i.status = "displayed" ∨ i.status = "exploited"
  post := fun i o => (o.received = true ↔ i.status = "received") ∧
                     (o.processed = true ↔ i.status = "processed") ∧
                     (o.displayed = true ↔ i.status = "displayed") ∧
                     (o.exploited = true ↔ i.status = "exploited") ∧
                     (o.received = true → i.status = "received") ∧
                     (o.processed = true → i.status = "processed") ∧
                     (o.displayed = true → i.status = "displayed") ∧
                     (o.exploited = true → i.status = "exploited")

example : Spec.pre { payloadId := "P123", status := "received" } ∧
          Spec.post { payloadId := "P123", status := "received" }
                    { received := true, processed := false, displayed := false, exploited := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { received := decide (x.status = "received"),
    processed := decide (x.status = "processed"),
    displayed := decide (x.status = "displayed"),
    exploited := decide (x.status = "exploited") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
