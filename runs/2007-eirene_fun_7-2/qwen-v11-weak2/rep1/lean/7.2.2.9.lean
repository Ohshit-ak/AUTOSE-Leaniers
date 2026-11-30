import ContractForge
open ContractForge

-- 7.2.2.9: 7.2.2.9 If the system is not able to connect the call, an audible and visual indication shall be provided to the user. (M) Send Railway emergency call
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  systemConnected : Bool
  callSent        : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication  : Bool
  callSent         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => ¬i.systemConnected
  post := fun i o =>
    (o.audibleIndication = true ∧ o.visualIndication = true) ↔ ¬i.systemConnected ∧
    o.callSent = i.callSent

example : Spec.pre { systemConnected := false, callSent := false } ∧
          Spec.post { systemConnected := false, callSent := false }
                    { audibleIndication := true, visualIndication := true, callSent := false } := by
  unfold Spec; decide
