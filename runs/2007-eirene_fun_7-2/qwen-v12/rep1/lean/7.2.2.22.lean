import ContractForge
open ContractForge

-- 7.2.2.22: 7.2.2.22 If the user moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the user. (M) Receive incoming Railway emergency call
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  userLocation : String
  inCall       : Bool
  callType     : String
  alert        : Bool
  deriving DecidableEq, Repr

structure Output where
  userLocation : String
  inCall       : Bool
  callType     : String
  alert        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.inCall = true
  post := fun i o => (o.alert = true ↔
    (i.callType = "Railway emergency call" ∧
     (i.userLocation = "outside group" ∨ i.userLocation = "outside broadcast call area")))

example : Spec.pre { userLocation := "outside group", inCall := true, callType := "Railway emergency call", alert := true } ∧
          Spec.post { userLocation := "outside group", inCall := true, callType := "Railway emergency call", alert := true }
                    { userLocation := "outside group", inCall := true, callType := "Railway emergency call", alert := true } := by
  unfold Spec; decide
