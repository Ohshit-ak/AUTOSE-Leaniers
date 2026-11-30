import ContractForge
open ContractForge

-- 5.2.2.46: 5.2.2.46 Once the driver has accepted the standard point-to-point call, it shall be connected appropriately, eg if the driver has accepted the call by lifting the handset, then the call shall be routed to the handset. (M) Receive incoming group or broadcast voice call
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  driverConnected : Bool
  callingDevice   : String
  deriving DecidableEq, Repr

structure Output where
  connectedTo     : String
  callingDevice   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverConnected
  post := fun i o => (o.connectedTo = i.callingDevice ↔ i.callingDevice = "group" ∨ i.callingDevice = "broadcast") ∧
                     (o.callingDevice = i.callingDevice)

example : Spec.pre { driverConnected := true, callingDevice := "group" } ∧
          Spec.post { driverConnected := true, callingDevice := "group" }
                    { connectedTo := "group", callingDevice := "group" } := by
  unfold Spec; decide
