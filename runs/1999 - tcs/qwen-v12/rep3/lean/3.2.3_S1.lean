import ContractForge
open ContractForge

-- 3.2.3/S1: The TCS will have the functionality necessary to manage all aspects of payload product handling to include receiving, processing, displaying, and performing limited exploitation.
-- compiles: True · rejects_bad_example: True · checked: True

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
