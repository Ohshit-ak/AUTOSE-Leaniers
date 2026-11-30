import ContractForge
open ContractForge

-- 13.5.3/S1: Confirmation of Railway emergency calls shall be implemented using the User to User Signalling supplementary service (UUS1).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callId : Nat
  timestamp : Nat
  emergency : Bool
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  timestamp : Nat
  deriving DecidableEq, Repr

-- IMPL: User to User Signalling supplementary service (UUS1)

def Spec : Contract Input Output where
  pre  := fun i => i.emergency = true
  post := fun i o => o.confirmed = true ∧ o.timestamp = i.timestamp

example : Spec.pre { callId := 123, timestamp := 1628456789, emergency := true } ∧
          Spec.post { callId := 123, timestamp := 1628456789, emergency := true }
                    { confirmed := true, timestamp := 1628456789 } := by
  unfold Spec; decide
