import ContractForge
open ContractForge

-- 7.2.1.2: 7.2.1.2 The following functions will be provided: Call related functions call authorised users; (M) call controller; (M) send Railway emergency calls; (M) receive Railway emergency calls; (M) receive incoming calls; (M) group and broadcast calls; (M) terminate calls; (M) shunting mode communications; (O) enter/leave direct mode; (O) Other functions switch radio on/off; (M) select language; (M) select mobile radio network; (M) adjust loudspeaker volume; (M) register and deregister functional number; (M) store/retrieve numbers and their details; (M) computer interface. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  authorisedUsers : List String
  controller : String
  railwayEmergencyCalls : List String
  incomingCalls : List String
  groups : List String
  callStatus : List String
  shuntingMode : Bool
  directMode : Bool
  radioOn : Bool
  language : String
  mobileNetwork : String
  volume : Nat
  functionalNumbers : List String
  numbersDetails : List String
  computerInterface : String
  deriving DecidableEq, Repr

structure Output where
  authorisedUsers : List String
  controller : String
  railwayEmergencyCalls : List String
  incomingCalls : List String
  groups : List String
  callStatus : List String
  shuntingMode : Bool
  directMode : Bool
  radioOn : Bool
  language : String
  mobileNetwork : String
  volume : Nat
  functionalNumbers : List String
  numbersDetails : List String
  computerInterface : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorisedUsers ≠ [] ∧ i.controller ≠ "" ∧
                  i.railwayEmergencyCalls ≠ [] ∧ i.incomingCalls ≠ [] ∧
                  i.groups ≠ [] ∧ i.callStatus ≠ [] ∧
                  i.functionalNumbers ≠ [] ∧ i.numbersDetails ≠ []
  post := fun i o => o.authorisedUsers = i.authorisedUsers ∧
                     o.controller = i.controller ∧
                     o.railwayEmergencyCalls = i.railwayEmergencyCalls ∧
                     o.incomingCalls = i.incomingCalls ∧
                     o.groups = i.groups ∧
                     o.callStatus = i.callStatus ∧
                     o.shuntingMode = i.shuntingMode ∧
                     o.directMode = i.directMode ∧
                     o.radioOn = i.radioOn ∧
                     o.language = i.language ∧
                     o.mobileNetwork = i.mobileNetwork ∧
                     o.volume = i.volume ∧
                     o.functionalNumbers = i.functionalNumbers ∧
                     o.numbersDetails = i.numbersDetails ∧
                     o.computerInterface = i.computerInterface

example : Spec.pre { authorisedUsers := ["user1", "user2"], controller := "ctrl1",
                     railwayEmergencyCalls := ["call1", "call2"], incomingCalls := ["call3", "call4"],
                     groups := ["group1", "group2"], callStatus := ["status1", "status2"],
                     shuntingMode := true, directMode := false, radioOn := true,
                     language := "en", mobileNetwork := "net1", volume := 50,
                     functionalNumbers := ["num1", "num2"], numbersDetails := ["detail1", "detail2"],
                     computerInterface := "comp1" } ∧
          Spec.post { authorisedUsers := ["user1", "user2"], controller := "ctrl1",
                      railwayEmergencyCalls := ["call1", "call2"], incomingCalls := ["call3", "call4"],
                      groups := ["group1", "group2"], callStatus := ["status1", "status2"],
                      shuntingMode := true, directMode := false, radioOn := true,
                      language := "en", mobileNetwork := "net1", volume := 50,
                      functionalNumbers := ["num1", "num2"], numbersDetails := ["detail1", "detail2"],
                      computerInterface := "comp1" }
                    { authorisedUsers := ["user1", "user2"], controller := "ctrl1",
                      railwayEmergencyCalls := ["call1", "call2"], incomingCalls := ["call3", "call4"],
                      groups := ["group1", "group2"], callStatus := ["status1", "status2"],
                      shuntingMode := true, directMode := false, radioOn := true,
                      language := "en", mobileNetwork := "net1", volume := 50,
                      functionalNumbers := ["num1", "num2"], numbersDetails := ["detail1", "detail2"],
                      computerInterface := "comp1" } := by
  unfold Spec; decide
