import ContractForge
open ContractForge

-- 2.5.4/S1: Systems supporting OM should be able to receive, parse and process messages for laboratory test request responses, in accordance with PHIN Laboratory Test Order Response Message Implementation Guide, available at www.cdc.gov/phin.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  parsed : Bool
  data   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.parsed = true ↔
    (i.message.toList.all Char.isAlphanum = true ∧
     (o.data = some "test" ∨ o.data = some "result" ∨ o.data = some "status"))

example : Spec.pre { message := "test123" } ∧
          Spec.post { message := "test123" }
                    { parsed := true, data := some "test" } := by
  unfold Spec; decide
