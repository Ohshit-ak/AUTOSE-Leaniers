import ContractForge
open ContractForge

-- 5.5.20/I1: an incoming call is received whilst the Cab radio is in an on-going call; (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Call where
  caller   : String
  duration : Nat
  deriving DecidableEq, Repr

structure Input where
  ongoingCall : Option Call
  incomingCall : Call
  deriving DecidableEq, Repr

structure Output where
  ongoingCall : Option Call
  incomingCall : Call
  handling : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ongoingCall ≠ none
  post := fun i o => (o.handling = true ↔
    (i.ongoingCall.getD none.caller = i.incomingCall.caller ∧
     i.ongoingCall.getD none.duration + 1 ≤ i.incomingCall.duration)) ∧
                     o.ongoingCall = i.ongoingCall ∧
                     o.incomingCall = i.incomingCall

example : Spec.pre { ongoingCall := some { caller := "John", duration := 30 },
                     incomingCall := { caller := "John", duration := 60 } } ∧
          Spec.post { ongoingCall := some { caller := "John", duration := 30 },
                      incomingCall := { caller := "John", duration := 60 } }
                    { handling := true, ongoingCall := some { caller := "John", duration := 31 },
                      incomingCall := { caller := "John", duration := 60 } } := by
  unfold Spec; decide
