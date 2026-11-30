import ContractForge
open ContractForge

-- 3.2.3/S1: The TCS will have the functionality necessary to manage all aspects of payload product handling to include receiving, processing, displaying, and performing limited exploitation.

-- L0 spec

structure Input where
  payloadId : String
  receiving  : Bool
  processing : Bool
  displaying : Bool
  exploiting : Bool
  deriving DecidableEq, Repr

structure Output where
  payloadId : String
  receiving  : Bool
  processing : Bool
  displaying : Bool
  exploiting : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.receiving ∨ i.processing ∨ i.displaying ∨ i.exploiting
  post := fun i o => o.payloadId = i.payloadId ∧
                     (o.receiving = true ↔ i.receiving) ∧
                     (o.processing = true ↔ i.processing) ∧
                     (o.displaying = true ↔ i.displaying) ∧
                     (o.exploiting = true ↔ i.exploiting)

example : Spec.pre { payloadId := "P123", receiving := true, processing := false,
                     displaying := false, exploiting := false } ∧
          Spec.post { payloadId := "P123", receiving := true, processing := false,
                      displaying := false, exploiting := false }
                    { payloadId := "P123", receiving := true, processing := false,
                      displaying := false, exploiting := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { payloadId := x.payloadId,
    receiving := decide (x.receiving),
    processing := decide (x.processing),
    displaying := decide (x.displaying),
    exploiting := decide (x.exploiting) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
