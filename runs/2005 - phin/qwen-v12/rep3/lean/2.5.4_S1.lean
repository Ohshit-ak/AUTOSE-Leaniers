import ContractForge
open ContractForge

-- 2.5.4/S1: Systems supporting OM should be able to receive, parse and process messages for laboratory test request responses, in accordance with PHIN Laboratory Test Order Response Message Implementation Guide, available at www.cdc.gov/phin.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  parsed : Bool
  data   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.parsed = true ↔
    (i.message.toList.all (fun c => c.isAlphanum) = true) ∧
    (i.message.length = 100) ∧
    (i.message.splitOn '/' = ["LAB", "TEST", "ORDER", "RESPONSE"]) ∧
    (i.message.splitOn '=' = ["labID", "testID", "orderID", "responseCode", "result"]) ∧
    o.data = i.message.splitOn '='.[4] ∧
    (i.message.splitOn '='.[5] = "positive" → o.data = "positive") ∧
    (i.message.splitOn '='.[5] = "negative" → o.data = "negative") ∧
    (i.message.splitOn '='.[5] = "indeterminate" → o.data = "indeterminate")

example : Spec.pre { message := "labID=testID=orderID=responseCode=resultCode=result" } ∧
          Spec.post { message := "labID=testID=orderID=responseCode=resultCode=result" }
                    { parsed := true, data := "positive" } := by
  unfold Spec; decide
