import ContractForge
open ContractForge

-- 3.2.3/S1: The TCS will have the functionality necessary to manage all aspects of payload product handling to include receiving, processing, displaying, and performing limited exploitation.
-- compiles: True · rejects_bad_example: None · checked: True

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
