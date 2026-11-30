import ContractForge
open ContractForge

-- 7.2.2.23: 7.2.2.23 Reception of this call shall proceed as for a standard group or broadcast call except that a distinctive audible and visual indication shall be provided. (M) Terminate calls
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callType : String
  deriving DecidableEq, Repr

structure Output where
  callTerminated : Bool
  visualIndication : Bool
  audibleIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType = "operational radio"
  post := fun i o => o.callTerminated = true ∧
                     o.visualIndication = true ∧
                     o.audibleIndication = true

example : Spec.pre { callType := "operational radio" } ∧
          Spec.post { callType := "operational radio" }
                    { callTerminated := true, visualIndication := true, audibleIndication := true } := by
  unfold Spec; decide
