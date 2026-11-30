import ContractForge
open ContractForge

-- 5.2.2.46: 5.2.2.46 Once the driver has accepted the standard point-to-point call, it shall be connected appropriately, eg if the driver has accepted the call by lifting the handset, then the call shall be routed to the handset. (M) Receive incoming group or broadcast voice call
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  driverAccepted : Bool
  callType       : String
  deriving DecidableEq, Repr

structure Output where
  connectedTo : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverAccepted = true ∧ (i.callType = "group" ∨ i.callType = "broadcast")
  post := fun i o => (o.connectedTo = "handset" ↔ i.callType = "point-to-point" ∧ i.driverAccepted = true)

example : Spec.pre { driverAccepted := true, callType := "broadcast" } ∧ Spec.post { driverAccepted := true, callType := "broadcast" } { connectedTo := "" } := by
  unfold Spec; decide
