import ContractForge
open ContractForge

-- 7.2.2.22: 7.2.2.22 If the user moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the user. (M) Receive incoming Railway emergency call

-- L0 spec

structure Input where
  userPosition : String
  callActive   : Bool
  callType     : String
  deriving DecidableEq, Repr

structure Output where
  userPosition : String
  callActive   : Bool
  callType     : String
  alert        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callActive = true
  post := fun i o => (o.alert = true ↔
    (i.callType = "Railway emergency call" ∧
     (i.userPosition = "outside group" ∨ i.userPosition = "outside broadcast call area")))

example : Spec.pre { userPosition := "outside group", callActive := true, callType := "Railway emergency call" } ∧
          Spec.post { userPosition := "outside group", callActive := true, callType := "Railway emergency call" }
                    { alert := true, userPosition := "outside group", callActive := true, callType := "Railway emergency call" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { userPosition := x.userPosition,
    callActive := x.callActive,
    callType := x.callType,
    alert := decide ((x.callType = "Railway emergency call" ∧
     (x.userPosition = "outside group" ∨ x.userPosition = "outside broadcast call area"))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
