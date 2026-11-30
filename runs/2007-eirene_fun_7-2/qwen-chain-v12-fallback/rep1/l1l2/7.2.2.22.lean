import ContractForge
open ContractForge

-- 7.2.2.22: 7.2.2.22 If the user moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the user. (M) Receive incoming Railway emergency call

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { userLocation := x.userLocation,
    inCall := x.inCall,
    callType := x.callType,
    alert := decide ((x.callType = "Railway emergency call" ∧
     (x.userLocation = "outside group" ∨ x.userLocation = "outside broadcast call area"))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
