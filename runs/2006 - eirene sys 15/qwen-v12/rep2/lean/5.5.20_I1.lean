import ContractForge
open ContractForge

-- 5.5.20/I1: an incoming call is received whilst the Cab radio is in an on-going call; (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Call where
  id : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  ongoingCall : Call
  incomingCall : Call
  deriving DecidableEq, Repr

structure Output where
  ongoingCall : Call
  incomingCall : Call
  newStatus : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ongoingCall.status = "ongoing" ∧ i.incomingCall.status = "incoming"
  post := fun i o => o.ongoingCall = i.ongoingCall ∧
                     o.incomingCall = i.incomingCall ∧
                     o.newStatus = "ongoing" ∧
                     (o.newStatus = "ongoing" ↔
                      (o.ongoingCall.id < o.incomingCall.id → o.newStatus = "incoming"))

example : Spec.pre { ongoingCall := { id := 1, status := "ongoing" },
                     incomingCall := { id := 2, status := "incoming" } } ∧
          Spec.post { ongoingCall := { id := 1, status := "ongoing" },
                      incomingCall := { id := 2, status := "incoming" } }
                    { ongoingCall := { id := 1, status := "ongoing" },
                      incomingCall := { id := 2, status := "incoming" },
                      newStatus := "ongoing" } := by
  unfold Spec; decide
