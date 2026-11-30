import ContractForge
open ContractForge

-- 7.2.1.2: 7.2.1.2 The following functions will be provided: Call related functions call authorised users; (M) call controller; (M) send Railway emergency calls; (M) receive Railway emergency calls; (M) receive incoming calls; (M) group and broadcast calls; (M) terminate calls; (M) shunting mode communications; (O) enter/leave direct mode; (O) Other functions switch radio on/off; (M) select language; (M) select mobile radio network; (M) adjust loudspeaker volume; (M) register and deregister functional number; (M) store/retrieve numbers and their details; (M) computer interface. (O)

-- L0 spec

structure Input where
  authorisedUsers : List String
  controller : String
  railwayEmergencyCall : String
  incomingCalls : List String
  groupBroadcastCalls : String
  terminateCalls : String
  shuntingMode : String
  directMode : Bool
  radioOnOff : Bool
  language : String
  mobileRadioNetwork : String
  loudspeakerVolume : Nat
  functionalNumber : Option String
  numbersDetails : List (String × String)
  computerInterface : String
  deriving DecidableEq, Repr

structure Output where
  authorisedUsers : List String
  controller : String
  railwayEmergencyCall : String
  incomingCalls : List String
  groupBroadcastCalls : String
  terminateCalls : String
  shuntingMode : String
  directMode : Bool
  radioOnOff : Bool
  language : String
  mobileRadioNetwork : String
  loudspeakerVolume : Nat
  functionalNumber : Option String
  numbersDetails : List (String × String)
  computerInterface : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorisedUsers ≠ [] ∧ i.controller ≠ "" ∧
                  i.railwayEmergencyCall ≠ "" ∧ i.incomingCalls ≠ [] ∧
                  i.groupBroadcastCalls ≠ "" ∧ i.terminateCalls ≠ "" ∧
                  i.shuntingMode ≠ "" ∧ i.functionalNumber.isSome →
                  i.radioOnOff = true ∧ i.language ≠ "" ∧
                  i.mobileRadioNetwork ≠ "" ∧ i.loudspeakerVolume ≥ 10 ∧
                  i.numbersDetails.Nodup ∧
                  i.computerInterface ≠ ""
  post := fun i o => o.authorisedUsers = i.authorisedUsers ∧
                     o.controller = i.controller ∧
                     o.railwayEmergencyCall = i.railwayEmergencyCall ∧
                     o.incomingCalls = i.incomingCalls ∧
                     o.groupBroadcastCalls = i.groupBroadcastCalls ∧
                     o.terminateCalls = i.terminateCalls ∧
                     o.shuntingMode = i.shuntingMode ∧
                     o.directMode = i.directMode ∧
                     o.radioOnOff = i.radioOnOff ∧
                     o.language = i.language ∧
                     o.mobileRadioNetwork = i.mobileRadioNetwork ∧
                     o.loudspeakerVolume = i.loudspeakerVolume ∧
                     o.functionalNumber = i.functionalNumber ∧
                     o.numbersDetails = i.numbersDetails ∧
                     o.computerInterface = i.computerInterface

example : Spec.pre { authorisedUsers := ["user1", "user2"], controller := "ctrl1",
                     railwayEmergencyCall := "emergency1", incomingCalls := ["call1", "call2"],
                     groupBroadcastCalls := "group1", terminateCalls := "term1",
                     shuntingMode := "shunt1", directMode := true, radioOnOff := true,
                     language := "en", mobileRadioNetwork := "net1", loudspeakerVolume := 50,
                     functionalNumber := some "func1", numbersDetails := [],
                     computerInterface := "comp1" } ∧
          Spec.post { authorisedUsers := ["user1", "user2"], controller := "ctrl1",
                      railwayEmergencyCall := "emergency1", incomingCalls := ["call1", "call2"],
                      groupBroadcastCalls := "group1", terminateCalls := "term1",
                      shuntingMode := "shunt1", directMode := true, radioOnOff := true,
                      language := "en", mobileRadioNetwork := "net1", loudspeakerVolume := 50,
                      functionalNumber := some "func1", numbersDetails := [],
                      computerInterface := "comp1" }
                    { authorisedUsers := ["user1", "user2"], controller := "ctrl1",
                      railwayEmergencyCall := "emergency1", incomingCalls := ["call1", "call2"],
                      groupBroadcastCalls := "group1", terminateCalls := "term1",
                      shuntingMode := "shunt1", directMode := true, radioOnOff := true,
                      language := "en", mobileRadioNetwork := "net1", loudspeakerVolume := 50,
                      functionalNumber := some "func1", numbersDetails := [],
                      computerInterface := "comp1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { authorisedUsers := x.authorisedUsers,
    controller := x.controller,
    railwayEmergencyCall := x.railwayEmergencyCall,
    incomingCalls := x.incomingCalls,
    groupBroadcastCalls := x.groupBroadcastCalls,
    terminateCalls := x.terminateCalls,
    shuntingMode := x.shuntingMode,
    directMode := x.directMode,
    radioOnOff := x.radioOnOff,
    language := x.language,
    mobileRadioNetwork := x.mobileRadioNetwork,
    loudspeakerVolume := x.loudspeakerVolume,
    functionalNumber := x.functionalNumber,
    numbersDetails := x.numbersDetails,
    computerInterface := x.computerInterface }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
