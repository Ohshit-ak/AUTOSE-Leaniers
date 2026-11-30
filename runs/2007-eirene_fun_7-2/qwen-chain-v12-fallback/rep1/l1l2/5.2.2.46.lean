import ContractForge
open ContractForge

-- 5.2.2.46: 5.2.2.46 Once the driver has accepted the standard point-to-point call, it shall be connected appropriately, eg if the driver has accepted the call by lifting the handset, then the call shall be routed to the handset. (M) Receive incoming group or broadcast voice call

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { connectedTo := if x.callingDevice = "group" ∨ x.callingDevice = "broadcast" then x.callingDevice else "not_group_or_broadcast",
    callingDevice := x.callingDevice }
