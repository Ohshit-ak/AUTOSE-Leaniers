import ContractForge
open ContractForge

-- 7.2.2.23: 7.2.2.23 Reception of this call shall proceed as for a standard group or broadcast call except that a distinctive audible and visual indication shall be provided. (M) Terminate calls
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callType : String
  callState : String
  deriving DecidableEq, Repr

structure Output where
  callType : String
  callState : String
  terminated : Bool
  visualIndication : Bool
  audibleIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType = "operational radio" ∧ i.callState = "reception"
  post := fun i o =>
    o.callType = i.callType ∧
    o.callState = i.callState ∧
    o.terminated = true ∧
    o.visualIndication = true ∧
    o.audibleIndication = true

example : Spec.pre { callType := "operational radio", callState := "reception" } ∧
          Spec.post { callType := "operational radio", callState := "reception" }
                    { callType := "operational radio", callState := "reception", terminated := true,
                      visualIndication := true, audibleIndication := true } := by
  unfold Spec; decide
