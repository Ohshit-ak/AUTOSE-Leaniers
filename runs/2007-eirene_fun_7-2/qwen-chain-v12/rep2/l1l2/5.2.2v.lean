import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)

-- L0 spec

structure Call where
  type : String
  deriving DecidableEq, Repr

structure Input where
  pushToTalk : Bool
  callType   : String
  deriving DecidableEq, Repr

structure Output where
  accepted   : Bool
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.pushToTalk = true
  post := fun i o => (o.accepted = true ↔ i.callType = "ergonomic" ∨ i.callType = "noise_reduction") ∧
                     (o.message = "Call accepted for ergonomic or noise reduction reasons." ↔ o.accepted = true) ∧
                     (o.message = "Call not accepted." ↔ o.accepted = false)

example : Spec.pre { pushToTalk := true, callType := "ergonomic" } ∧
          Spec.post { pushToTalk := true, callType := "ergonomic" }
                    { accepted := true, message := "Call accepted for ergonomic or noise reduction reasons." } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  accepted   : Bool
  message    : String
  deriving DecidableEq, Repr

def ComputeDecisionContract : Contract Input Mid where
  pre  := fun i => i.pushToTalk = true
  post := fun i m => (m.accepted = true ↔ i.callType = "ergonomic" ∨ i.callType = "noise_reduction")

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.message = "Call accepted for ergonomic or noise reduction reasons." ↔ m.accepted = true) ∧
                     (o.message = "Call not accepted." ↔ m.accepted = false)
