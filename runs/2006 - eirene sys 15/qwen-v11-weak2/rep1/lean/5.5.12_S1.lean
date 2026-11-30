import ContractForge
open ContractForge

-- 5.5.12/S1: Unless otherwise indicated at time of entry, calls from the stored numbers list shall be initiated as voice calls.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callType : Option String
  storedNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callType : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType = none
  post := fun i o => o.callInitiated = true ∧
                     (o.callType = "voice" ↔ i.storedNumbers.length > 0)

example : Spec.pre { callType := none, storedNumbers := ["1234567890"] } ∧
          Spec.post { callType := none, storedNumbers := ["1234567890"] }
                    { callInitiated := true, callType := "voice" } := by
  unfold Spec; decide
