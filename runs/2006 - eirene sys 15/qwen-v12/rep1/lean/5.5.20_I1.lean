import ContractForge
open ContractForge

-- 5.5.20/I1: an incoming call is received whilst the Cab radio is in an on-going call; (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Call where
  caller   : String
  receiver : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  ongoingCall : Option Call
  incomingCall: Option Call
  deriving DecidableEq, Repr

structure Output where
  ongoingCall : Option Call
  incomingCall: Option Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ongoingCall ≠ none ∧ i.incomingCall ≠ none ∧
                  (i.ongoingCall.getD { caller := "", receiver := "", status := "ongoing" }).status = "ongoing" ∧
                  (i.incomingCall.getD { caller := "", receiver := "", status := "incoming" }).status = "incoming"
  post := fun i o => 
    (o.ongoingCall = i.ongoingCall ∧ o.incomingCall = i.incomingCall) ∧
    (o.ongoingCall.getD { caller := "", receiver := "", status := "ongoing" }).status = "ongoing" ∧
    (o.incomingCall.getD { caller := "", receiver := "", status := "incoming" }).status = "incoming"

example : Spec.pre { ongoingCall := some { caller := "John", receiver := "Jane", status := "ongoing" },
                     incomingCall := some { caller := "Bob", receiver := "Alice", status := "incoming" } } ∧
          Spec.post { ongoingCall := some { caller := "John", receiver := "Jane", status := "ongoing" },
                      incomingCall := some { caller := "Bob", receiver := "Alice", status := "incoming" } }
                    { ongoingCall := some { caller := "John", receiver := "Jane", status := "ongoing" },
                      incomingCall := some { caller := "Bob", receiver := "Alice", status := "incoming" } } := by
  unfold Spec; decide
