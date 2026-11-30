import ContractForge
open ContractForge

-- 5.2.3.9: 5.2.3.9 Switch off shall be soft so that the Cab radio completes the following housekeeping functions before actually switching off: (M) controlled termination of a current call; deregister train number (where applicable); store required data; confirmation of Railway emergency calls (see section 13).

-- L0 spec

structure Input where
  isOn : Bool
  callActive : Bool
  trainNumberRegistered : Bool
  emergencyCallActive : Bool
  dataToStore : List String
  deriving DecidableEq, Repr

structure Output where
  isOn : Bool
  callActive : Bool
  trainNumberRegistered : Bool
  emergencyCallActive : Bool
  dataToStore : List String
  confirmationGiven : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isOn = true
  post := fun i o => (o.isOn = false ↔
    (i.callActive → o.callActive = false) ∧
    (i.trainNumberRegistered → o.trainNumberRegistered = false) ∧
    (i.dataToStore.Nodup → o.dataToStore = i.dataToStore) ∧
    (i.emergencyCallActive → o.emergencyCallActive = false) ∧
    o.confirmationGiven = true)

example : Spec.pre { isOn := true, callActive := true, trainNumberRegistered := true,
                     emergencyCallActive := true, dataToStore := ["data1", "data2"] } ∧
          Spec.post { isOn := true, callActive := true, trainNumberRegistered := true,
                      emergencyCallActive := true, dataToStore := ["data1", "data2"] }
                    { isOn := false, callActive := false, trainNumberRegistered := false,
                      emergencyCallActive := false, dataToStore := ["data1", "data2"], confirmationGiven := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { isOn := false,
    callActive := if x.callActive then false else x.callActive,
    trainNumberRegistered := if x.trainNumberRegistered then false else x.trainNumberRegistered,
    emergencyCallActive := if x.emergencyCallActive then false else x.emergencyCallActive,
    dataToStore := x.dataToStore,
    confirmationGiven := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
