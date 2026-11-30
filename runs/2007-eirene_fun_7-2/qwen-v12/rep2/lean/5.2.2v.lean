import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)
-- compiles: True · rejects_bad_example: True · checked: True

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
