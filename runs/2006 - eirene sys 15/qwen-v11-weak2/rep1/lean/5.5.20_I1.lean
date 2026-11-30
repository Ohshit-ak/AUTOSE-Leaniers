import ContractForge
open ContractForge

-- 5.5.20/I1: an incoming call is received whilst the Cab radio is in an on-going call; (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Call where
  id : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  ongoingCall : Option Call
  incomingCall : Call
  deriving DecidableEq, Repr

structure Output where
  ongoingCall : Option Call
  incomingCall : Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ongoingCall ≠ none
  post := fun i o => 
    (o.ongoingCall = i.ongoingCall ∧ o.incomingCall = i.incomingCall) ∧
    (o.ongoingCall.getD { id := 0, status := "idle" }).status = "ongoing" ∧
    o.incomingCall.status = "incoming"

example : Spec.pre { ongoingCall := some { id := 1, status := "ongoing" },
                     incomingCall := { id := 2, status := "incoming" } } ∧
          Spec.post { ongoingCall := some { id := 1, status := "ongoing" },
                      incomingCall := { id := 2, status := "incoming" } }
                    { ongoingCall := some { id := 1, status := "ongoing" },
                      incomingCall := { id := 2, status := "incoming" } } := by
  unfold Spec; decide
