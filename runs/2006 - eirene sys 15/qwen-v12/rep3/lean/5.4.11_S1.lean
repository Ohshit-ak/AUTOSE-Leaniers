import ContractForge
open ContractForge

-- 5.4.11/S1: On-train functions for equipment physically connected to the Cab radio shall be registered or deregistered automatically based on a USSD message (see section 11) sent by the Cab radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functions : List String
  deriving DecidableEq, Repr

structure Output where
  functions : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True  -- No assumptions about the initial state
  post := fun i o => (o.functions = i.functions ∧
                      (i.functions.Nodup ↔ o.functions.Nodup)) ∧
                   (i.functions.all (fun f => f.length > 0) ↔
                    o.functions.all (fun f => f.length > 0))

example : Spec.pre { functions := ["func1", "func2"] } ∧
          Spec.post { functions := ["func1", "func2"] }
                    { functions := ["func1", "func2"] } := by
  unfold Spec; decide
