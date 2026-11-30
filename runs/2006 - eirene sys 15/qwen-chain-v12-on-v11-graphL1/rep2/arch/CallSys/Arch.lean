import ContractForge
open ContractForge

-- L1 architecture of CallSys (generated; statements by the harness)

-- locked context sha 140bfa1e57ad; chain: ElapseMicro → DtmfSequence → Mobile → Network → Functional → Call → Confirm → Store

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_10_5_1_s1
-- 10.5.1/S1
structure Network where
  code : String
  priority : Nat
  deriving DecidableEq, Repr

structure SIM where
  networks : List Network
  deriving DecidableEq, Repr

structure Input where
  sim : SIM
  automaticSelection : Bool
  deriving DecidableEq, Repr

structure Output where
  selectedNetwork : Option Network
  networksDisplayed : List Network
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sim.networks.Nodup && i.sim.networks.all (fun n => 1 ≤ n.priority)
  post := fun i o =>
    (o.selectedNetwork.isSome ↔ i.automaticSelection) ∧
    (o.networksDisplayed.length ≤ i.sim.networks.length) ∧
    (∀ n ∈ o.networksDisplayed, n ∈ i.sim.networks) ∧
    o.networksDisplayed.length ≤ 100 ∧
    List.Pairwise (fun a b => a.priority ≥ b.priority) o.networksDisplayed
end L0_10_5_1_s1

namespace L0_11_3_12_s1
-- 11.3.12/S1
structure Input where
  mobileId : Nat
  deriving DecidableEq, Repr

structure Output where
  mobileId : Nat
  success  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileId ≠ 0
  post := fun i o => o.mobileId = i.mobileId ∧
                     (o.success = true ↔ o.mobileId ≠ 0) ∧
                     (o.success = false → o.mobileId = 0)
end L0_11_3_12_s1

namespace L0_11_3_15_s1
-- 11.3.15/S1
structure FunctionalNumber where
  number : Nat
  registered : Bool
  deriving DecidableEq, Repr

structure Input where
  number : Nat
  registered : Bool
  deriving DecidableEq, Repr

structure Output where
  deregistered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered
  post := fun i o => o.deregistered = false ∧
                     (o.deregistered = true ↔ i.registered = false)
end L0_11_3_15_s1

namespace L0_11_3_8_s1
-- 11.3.8/S1
structure Input where
  mobileNumber : String
  deriving DecidableEq, Repr

structure Output where
  isValid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNumber ≠ ""
  post := fun i o => o.isValid = true ↔
    (i.mobileNumber.toList.all Char.isDigit = true) ∧
    (i.mobileNumber.length = 10)
end L0_11_3_8_s1

namespace L0_11_3_9_s1
-- 11.3.9/S1
structure Input where
  mobileNumber : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNumber ≠ ""
  post := fun i o => (o.success = true ↔
    i.mobileNumber.toList.all Char.isDigit = true) ∧
                     (o.success = false → o.message = "Invalid mobile number")
end L0_11_3_9_s1

namespace L0_11_5_3_s1
-- 11.5.3/S1
structure Input where
  callingPartyFunctionalNumber : Option String
  callingPartyIsRegistered      : Bool
  callingPartyCLI               : String
  deriving DecidableEq, Repr

structure Output where
  displayedCLI : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callingPartyFunctionalNumber = none ∨ ¬i.callingPartyIsRegistered
  post := fun i o => (o.displayedCLI = i.callingPartyCLI ↔
    (i.callingPartyFunctionalNumber = none ∨ ¬i.callingPartyIsRegistered))
end L0_11_5_3_s1

namespace L0_11_5_4_s1
-- 11.5.4/S1
structure Input where
  callingPartyNumber : String
  deriving DecidableEq, Repr

structure Output where
  calledPartyNumber : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callingPartyNumber ≠ ""
  post := fun i o => o.calledPartyNumber = i.callingPartyNumber ∧
                     (o.calledPartyNumber ≠ i.callingPartyNumber →
                      o.calledPartyNumber = "0000000000")
end L0_11_5_4_s1

namespace L0_13_5_10i_s1
-- 13.5.10i/S1
structure Input where
  message : String
  format  : String
  deriving DecidableEq, Repr

structure Output where
  decoded : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.format = "A" ∨ i.format = "B"
  post := fun i o => o.decoded = if i.format = "A" then "Decoded format A" else "Decoded format B"
end L0_13_5_10i_s1

namespace L0_13_5_2_s2
-- 13.5.2/S2
structure Input where
  priority : Nat
  confirmed : Bool
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.priority = 1  -- Assume 1 is the 'Railway emergency' priority
  post := fun i o => o.confirmed = true ∧
                     (o.confirmed = i.confirmed → i.priority = 1)
end L0_13_5_2_s2

namespace L0_13_5_3_s1
-- 13.5.3/S1
structure Input where
  callId : Nat
  emergency : Bool
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  deriving DecidableEq, Repr

-- IMPL: User to User Signalling supplementary service (UUS1)
def Spec : Contract Input Output where
  pre  := fun i => i.emergency = true
  post := fun i o => o.confirmed = i.emergency
end L0_13_5_3_s1

namespace L0_13_5_5_s1
-- 13.5.5/S1
structure Input where
  priority : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.priority = 4
  post := fun i o => o.confirmed = true
end L0_13_5_5_s1

namespace L0_13_5_7_s1
-- 13.5.7/S1
structure Input where
  shortCode : String
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  message   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shortCode.length = 4 ∧
                  i.shortCode.toList.all Char.isDigit = true
  post := fun i o => (o.confirmed = true ↔ i.shortCode = "1122") ∧
                     (o.confirmed = false → o.message = "Invalid short code")
end L0_13_5_7_s1

namespace L0_13_5_9_s1
-- 13.5.9/S1
structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.confirmed = true ↔
    (i.message = "M" ∨
     i.message = "m" ∨
     i.message = "Emergency call confirmed" ∨
     i.message = "Emergency call confirmed in progress")
end L0_13_5_9_s1

namespace L0_14_4_3_s1
-- 14.4.3/S1
structure Input where
  shuntingTeamLeader : Bool
  inShuntingMode     : Bool
  initiatingCall     : Bool
  deriving DecidableEq, Repr

structure Output where
  allowedToInitiate : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.initiatingCall = true
  post := fun i o => (o.allowedToInitiate = true ↔
    (i.shuntingTeamLeader = true ∧ i.inShuntingMode = false)) ∨
    (o.allowedToInitiate = false ↔
    (i.shuntingTeamLeader = false ∨ i.inShuntingMode = true))
end L0_14_4_3_s1

namespace L0_14_6_1_s1
-- 14.6.1/S1
structure Input where
  functionalNumber : String
  isRegistered     : Bool
  groupMembers     : List String
  deriving DecidableEq, Repr

structure Output where
  joinedGroup      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isRegistered
  post := fun i o => o.joinedGroup ↔
    (i.functionalNumber ≠ "" ∧
     ∃ gn ∈ i.groupMembers, gn = i.functionalNumber)
end L0_14_6_1_s1

namespace L0_3_3_4_s1
-- 3.3.4/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 300000
end L0_3_3_4_s1

namespace L0_3_4_3_s1
-- 3.4.3/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros < 250000
end L0_3_4_3_s1

namespace L0_3_7_2_s1
-- 3.7.2/S1
structure Input where
  dtmfSequence : String
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  deriving DecidableEq, Repr

-- IMPL: The network checks for the 3-digit sequence "***" in the DTMF signals.
def Spec : Contract Input Output where
  pre  := fun i => i.dtmfSequence.length = 3
  post := fun i o => o.terminated = true ↔ i.dtmfSequence = "***"
end L0_3_7_2_s1

namespace L0_3_7_3_s1
-- 3.7.3/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  durationBound : Nat
  gapBound      : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ o.durationBound ∧
                     o.elapsedMicros ≤ o.gapBound ∧
                     o.elapsedMicros ≤ 70000 ∧
                     o.elapsedMicros ≤ 5000 ∧
                     o.elapsedMicros ≤ 65000
end L0_3_7_3_s1

namespace L0_3_8_4_s1
-- 3.8.4/S1
structure Input where
  dtmfSequence : String
  talkingControllers : List String
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  deriving DecidableEq, Repr

-- IMPL: DTMF sequence processing

def Spec : Contract Input Output where
  pre  := fun i => i.dtmfSequence.length = 3 ∧ i.dtmfSequence.toList.all (fun c => c == '*')
  post := fun i o => o.sent = true ↔
    i.talkingControllers.length = 0 ∨
    (∀ c ∈ i.talkingControllers, i.dtmfSequence = "#**" ∧ o.sent = true)
end L0_3_8_4_s1

namespace L0_4_5_21_s1
-- 4.5.21/S1
structure Input where
  transmitDutyCycle  : Nat
  receiveDutyCycle   : Nat
  callType          : String
  deriving DecidableEq, Repr

structure Output where
  requiredBatteryCapacity : Nat
  deriving DecidableEq, Repr

-- Helper definition to check the call type and duty cycles
def checkCallType (callType : String) : Bool :=
  callType = "call1" ∨ callType = "call2" ∨ callType = "call3"

def Spec : Contract Input Output where
  pre  := fun i => checkCallType i.callType
  post := fun i o => (o.requiredBatteryCapacity = 100 * i.transmitDutyCycle + 20 * i.receiveDutyCycle ↔
    (i.callType = "call1" → i.transmitDutyCycle = 30 ∧ i.receiveDutyCycle = 20) ∧
    (i.callType = "call2" → i.transmitDutyCycle = 40 ∧ i.receiveDutyCycle = 10) ∧
    (i.callType = "call3" → i.transmitDutyCycle = 50 ∧ i.receiveDutyCycle = 30))
end L0_4_5_21_s1

namespace L0_5_3_12_s1
-- 5.3.12/S1
structure Input where
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  displayed : String
  stored    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.length ≤ 1 ∧ i.messages.any (fun m => m.length ≤ 160)
  post := fun i o => o.displayed = i.messages.head?.getD "" ∧
                     o.stored = i.messages.head?.getD "" ∧
                     o.displayed = o.stored
end L0_5_3_12_s1

namespace L0_5_3_9_s2
-- 5.3.9/S2
structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  functionalNumbers : List FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  contacted : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumbers.Nodup
  post := fun i o => o.contacted = i.functionalNumbers ∧
                     o.contacted.length = i.functionalNumbers.length ∧
                     ∀ fn ∈ o.contacted, ∃ fn' ∈ i.functionalNumbers, fn.number = fn'.number
end L0_5_3_9_s2

namespace L0_5_4_11_s1
-- 5.4.11/S1
structure Input where
  registeredFunctions : List String
  deriving DecidableEq, Repr

structure Output where
  registeredFunctions : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.registeredFunctions = i.registeredFunctions ∧
                     (o.registeredFunctions.length = i.registeredFunctions.length ∧
                      ∀ f ∈ o.registeredFunctions, f ∈ i.registeredFunctions)
end L0_5_4_11_s1

namespace L0_5_4_2_s1
-- 5.4.2/S1
structure Input where
  cabId : Nat
  networkRegistration : Bool
  deriving DecidableEq, Repr

structure Output where
  cabId : Nat
  networkRegistered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.networkRegistration = true
  post := fun i o => o.cabId = i.cabId ∧ o.networkRegistered = true
end L0_5_4_2_s1

namespace L0_5_4_8_s1
-- 5.4.8/S1
structure Input where
  deregistered : Bool
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.deregistered = true
  post := fun i o => o.sent = true ∧ o.message = "USSD deregistration message"
end L0_5_4_8_s1

namespace L0_5_4_9_s1
-- 5.4.9/S1
structure Input where
  functions : List String
  registered : Bool
  activation : Bool
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered
  post := fun i o => (o.sent = true ↔
    (i.activation ∧ ∃ f ∈ i.functions, f = "additional_on_train_function") ∨
    (¬i.activation ∧ o.sent = false)) ∧
    (o.message = "USSD message sent" ↔ o.sent = true)
end L0_5_4_9_s1

namespace L0_5_5_11_s1
-- 5.5.11/S1
structure Input where
  storedNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callType      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.storedNumbers ≠ []
  post := fun i o => o.callInitiated = true ↔
    ∃ s ∈ i.storedNumbers, s = "M" ∧
    (o.callType = "M" ↔ s = "M") ∧
    (o.callInitiated = false → o.callType = "")
end L0_5_5_11_s1

namespace L0_5_5_12_s1
-- 5.5.12/S1
structure Input where
  callNumber : String
  callType   : Option String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callType      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callNumber ≠ ""
  post := fun i o => (o.callInitiated = true ↔
    (i.callType = none → o.callType = "voice") ∧
    (i.callType ≠ none → o.callType = i.callType.get!))
end L0_5_5_12_s1

namespace L0_5_5_20_i1
-- 5.5.20/I1
structure Input where
  onGoingCall : Bool
  incomingCall : Bool
  deriving DecidableEq, Repr

structure Output where
  onGoingCall : Bool
  incomingCall : Bool
  handling : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.onGoingCall = true ∧ i.incomingCall = true
  post := fun i o => (o.onGoingCall = i.onGoingCall ∧
                      o.incomingCall = i.incomingCall ∧
                      o.handling = true)
end L0_5_5_20_i1

namespace L0_5_5_3_s1
-- 5.5.3/S1
structure Call where
  id : Nat
  driver : String
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  driver : String
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driver ≠ ""
  post := fun i o => 
    (∀ c ∈ o.calls, c ∈ i.calls ∧ (c.status = "terminated" ↔ c.driver = i.driver)) ∧
    o.calls.length = i.calls.length
end L0_5_5_3_s1

namespace L0_5_5_9_s1
-- 5.5.9/S1
structure StoredNumber where
  name  : String
  number : String
  deriving DecidableEq, Repr

structure Input where
  selectedNumber : Option StoredNumber
  callsInProgress : Nat
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callsInProgress : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedNumber.isSome
  post := fun i o => o.callInitiated = true ∧
                     o.callsInProgress = i.callsInProgress + 1
end L0_5_5_9_s1

namespace L0_5_6_3_s1
-- 5.6.3/S1
structure Input where
  networkSelection : String
  network          : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.networkSelection ≠ "" ∧ i.networkSelection ≠ i.network
  post := fun i o => (o.registered = true ↔ i.networkSelection = o.network) ∧
                     (o.registered = false →
                      (i.networkSelection = i.network ∧ o.network = i.network) ∨
                      (i.networkSelection ≠ i.network ∧ o.network = i.networkSelection))
end L0_5_6_3_s1

namespace L0_5_6_4i_s1
-- 5.6.4i/S1
structure Input where
  directedNetworkSelection : Bool
  ongoingVoiceCalls : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication : Bool
  networkChangeDeferred : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.directedNetworkSelection = true ∧ i.ongoingVoiceCalls = true
  post := fun i o => (o.audibleIndication = true ↔ i.directedNetworkSelection = true) ∧
                     (o.visualIndication = true ↔ i.directedNetworkSelection = true) ∧
                     (o.networkChangeDeferred = true ↔
                      (i.directedNetworkSelection = true ∧ i.ongoingVoiceCalls = true))
end L0_5_6_4i_s1

namespace L0_5_6_5_s1
-- 5.6.5/S1
structure Input where
  cabRadioConfig : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network : String
  deriving DecidableEq, Repr

-- IMPL: EN 301 515, Index [19] - GSM "Manual" network selection procedure

def Spec : Contract Input Output where
  pre  := fun i => i.cabRadioConfig = "Manual"
  post := fun i o => o.registered = true ∧
                     o.network = "RequiredNetwork"
end L0_5_6_5_s1

namespace L0_5_7_14_s1
-- 5.7.14/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 21600000000 ∧ o.elapsedMicros ≥ 21599999999
end L0_5_7_14_s1

namespace L0_5_7_9_s1
-- 5.7.9/S1
structure Input where
  simIntegrated : Bool
  maintenanceStaff : Bool
  deriving DecidableEq, Repr

structure Output where
  simIntegrated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.simIntegrated = true ∧ i.maintenanceStaff = false
  post := fun i o => o.simIntegrated = i.simIntegrated ∧
                     (o.simIntegrated = false ↔ i.maintenanceStaff = true)
end L0_5_7_9_s1

namespace L0_7_3_3_s1
-- 7.3.3/S1
structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  functionalNumber : String
  subscriberIMSI   : String
  deregister      : Bool
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  message    : String
  deriving DecidableEq, Repr

-- A functional number is valid if it consists of exactly 10 digits
def ValidFunctionalNumber (fn : String) : Bool :=
  fn.length = 10 ∧ fn.toList.all Char.isDigit = true

def Spec : Contract Input Output where
  pre  := fun i => ValidFunctionalNumber i.functionalNumber
  post := fun i o =>
    (o.registered = true ↔
      (i.deregister = false →
        -- If not deregistering, the functional number is registered
        true
      ) ∧
      -- If deregistering, the functional number is unregistered
      (i.deregister = true →
        false
      )
    ) ∧
    (o.message = "Functional number registered." ↔ o.registered = true) ∧
    (o.message = "Functional number deregistered." ↔ o.registered = false)
end L0_7_3_3_s1

namespace L0_8_2_2_s1
-- 8.2.2/S1
structure Input where
  dtmfSequence : String
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dtmfSequence.length = 3
  post := fun i o => o.terminated = true ↔ i.dtmfSequence = "***"
end L0_8_2_2_s1

namespace L0_8_2_3_s1
-- 8.2.3/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  durationBound : Nat
  gapBound      : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ o.durationBound ∧ o.elapsedMicros ≤ o.gapBound
end L0_8_2_3_s1

namespace L0_8_3_2_s1
-- 8.3.2/S1
structure Input where
  callerType : String
  deriving DecidableEq, Repr

structure Output where
  muted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callerType ≠ "originator" ∧ i.callerType ≠ "joiner" ∧
                  i.callerType ≠ "re-joiner" ∧ i.callerType ≠ "first-time speaker"
  post := fun i o => o.muted = true ∧
                     (i.callerType = "speaker" → o.muted = true)
end L0_8_3_2_s1

namespace L0_8_3_3_s1
-- 8.3.3/S1
structure Input where
  dtmfSequence : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  dtmfSequence : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dtmfSequence.length = 3 ∧ i.dtmfSequence.toList.all (· == '#')
  post := fun i o => (o.dtmfSequence = "#" ∧ 95000 ≤ o.elapsedMicros ∧ o.elapsedMicros ≤ 105000) ↔
                     (i.dtmfSequence = "###" ∧ o.elapsedMicros ≤ 100000) ∧
                     (o.dtmfSequence ≠ "#" → o.elapsedMicros ≤ 5000)
end L0_8_3_3_s1

/-- Messages of CallSys: a request to and a response from each operation. -/
inductive CallSysMsg where
  | req_10_5_1_s1 (i : L0_10_5_1_s1.Input)
  | res_10_5_1_s1 (o : L0_10_5_1_s1.Output)
  | req_11_3_12_s1 (i : L0_11_3_12_s1.Input)
  | res_11_3_12_s1 (o : L0_11_3_12_s1.Output)
  | req_11_3_15_s1 (i : L0_11_3_15_s1.Input)
  | res_11_3_15_s1 (o : L0_11_3_15_s1.Output)
  | req_11_3_8_s1 (i : L0_11_3_8_s1.Input)
  | res_11_3_8_s1 (o : L0_11_3_8_s1.Output)
  | req_11_3_9_s1 (i : L0_11_3_9_s1.Input)
  | res_11_3_9_s1 (o : L0_11_3_9_s1.Output)
  | req_11_5_3_s1 (i : L0_11_5_3_s1.Input)
  | res_11_5_3_s1 (o : L0_11_5_3_s1.Output)
  | req_11_5_4_s1 (i : L0_11_5_4_s1.Input)
  | res_11_5_4_s1 (o : L0_11_5_4_s1.Output)
  | req_13_5_10i_s1 (i : L0_13_5_10i_s1.Input)
  | res_13_5_10i_s1 (o : L0_13_5_10i_s1.Output)
  | req_13_5_2_s2 (i : L0_13_5_2_s2.Input)
  | res_13_5_2_s2 (o : L0_13_5_2_s2.Output)
  | req_13_5_3_s1 (i : L0_13_5_3_s1.Input)
  | res_13_5_3_s1 (o : L0_13_5_3_s1.Output)
  | req_13_5_5_s1 (i : L0_13_5_5_s1.Input)
  | res_13_5_5_s1 (o : L0_13_5_5_s1.Output)
  | req_13_5_7_s1 (i : L0_13_5_7_s1.Input)
  | res_13_5_7_s1 (o : L0_13_5_7_s1.Output)
  | req_13_5_9_s1 (i : L0_13_5_9_s1.Input)
  | res_13_5_9_s1 (o : L0_13_5_9_s1.Output)
  | req_14_4_3_s1 (i : L0_14_4_3_s1.Input)
  | res_14_4_3_s1 (o : L0_14_4_3_s1.Output)
  | req_14_6_1_s1 (i : L0_14_6_1_s1.Input)
  | res_14_6_1_s1 (o : L0_14_6_1_s1.Output)
  | req_3_3_4_s1 (i : L0_3_3_4_s1.Input)
  | res_3_3_4_s1 (o : L0_3_3_4_s1.Output)
  | req_3_4_3_s1 (i : L0_3_4_3_s1.Input)
  | res_3_4_3_s1 (o : L0_3_4_3_s1.Output)
  | req_3_7_2_s1 (i : L0_3_7_2_s1.Input)
  | res_3_7_2_s1 (o : L0_3_7_2_s1.Output)
  | req_3_7_3_s1 (i : L0_3_7_3_s1.Input)
  | res_3_7_3_s1 (o : L0_3_7_3_s1.Output)
  | req_3_8_4_s1 (i : L0_3_8_4_s1.Input)
  | res_3_8_4_s1 (o : L0_3_8_4_s1.Output)
  | req_4_5_21_s1 (i : L0_4_5_21_s1.Input)
  | res_4_5_21_s1 (o : L0_4_5_21_s1.Output)
  | req_5_3_12_s1 (i : L0_5_3_12_s1.Input)
  | res_5_3_12_s1 (o : L0_5_3_12_s1.Output)
  | req_5_3_9_s2 (i : L0_5_3_9_s2.Input)
  | res_5_3_9_s2 (o : L0_5_3_9_s2.Output)
  | req_5_4_11_s1 (i : L0_5_4_11_s1.Input)
  | res_5_4_11_s1 (o : L0_5_4_11_s1.Output)
  | req_5_4_2_s1 (i : L0_5_4_2_s1.Input)
  | res_5_4_2_s1 (o : L0_5_4_2_s1.Output)
  | req_5_4_8_s1 (i : L0_5_4_8_s1.Input)
  | res_5_4_8_s1 (o : L0_5_4_8_s1.Output)
  | req_5_4_9_s1 (i : L0_5_4_9_s1.Input)
  | res_5_4_9_s1 (o : L0_5_4_9_s1.Output)
  | req_5_5_11_s1 (i : L0_5_5_11_s1.Input)
  | res_5_5_11_s1 (o : L0_5_5_11_s1.Output)
  | req_5_5_12_s1 (i : L0_5_5_12_s1.Input)
  | res_5_5_12_s1 (o : L0_5_5_12_s1.Output)
  | req_5_5_20_i1 (i : L0_5_5_20_i1.Input)
  | res_5_5_20_i1 (o : L0_5_5_20_i1.Output)
  | req_5_5_3_s1 (i : L0_5_5_3_s1.Input)
  | res_5_5_3_s1 (o : L0_5_5_3_s1.Output)
  | req_5_5_9_s1 (i : L0_5_5_9_s1.Input)
  | res_5_5_9_s1 (o : L0_5_5_9_s1.Output)
  | req_5_6_3_s1 (i : L0_5_6_3_s1.Input)
  | res_5_6_3_s1 (o : L0_5_6_3_s1.Output)
  | req_5_6_4i_s1 (i : L0_5_6_4i_s1.Input)
  | res_5_6_4i_s1 (o : L0_5_6_4i_s1.Output)
  | req_5_6_5_s1 (i : L0_5_6_5_s1.Input)
  | res_5_6_5_s1 (o : L0_5_6_5_s1.Output)
  | req_5_7_14_s1 (i : L0_5_7_14_s1.Input)
  | res_5_7_14_s1 (o : L0_5_7_14_s1.Output)
  | req_5_7_9_s1 (i : L0_5_7_9_s1.Input)
  | res_5_7_9_s1 (o : L0_5_7_9_s1.Output)
  | req_7_3_3_s1 (i : L0_7_3_3_s1.Input)
  | res_7_3_3_s1 (o : L0_7_3_3_s1.Output)
  | req_8_2_2_s1 (i : L0_8_2_2_s1.Input)
  | res_8_2_2_s1 (o : L0_8_2_2_s1.Output)
  | req_8_2_3_s1 (i : L0_8_2_3_s1.Input)
  | res_8_2_3_s1 (o : L0_8_2_3_s1.Output)
  | req_8_3_2_s1 (i : L0_8_3_2_s1.Input)
  | res_8_3_2_s1 (o : L0_8_3_2_s1.Output)
  | req_8_3_3_s1 (i : L0_8_3_3_s1.Input)
  | res_8_3_3_s1 (o : L0_8_3_3_s1.Output)

/-- The system spec of CallSys: every L0 spec of the group, one case per operation. -/
def CallSysSystemSpec : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_10_5_1_s1 i => ∃ o, m' = .res_10_5_1_s1 o ∧ L0_10_5_1_s1.Spec.post i o
    | .req_11_3_12_s1 i => ∃ o, m' = .res_11_3_12_s1 o ∧ L0_11_3_12_s1.Spec.post i o
    | .req_11_3_15_s1 i => ∃ o, m' = .res_11_3_15_s1 o ∧ L0_11_3_15_s1.Spec.post i o
    | .req_11_3_8_s1 i => ∃ o, m' = .res_11_3_8_s1 o ∧ L0_11_3_8_s1.Spec.post i o
    | .req_11_3_9_s1 i => ∃ o, m' = .res_11_3_9_s1 o ∧ L0_11_3_9_s1.Spec.post i o
    | .req_11_5_3_s1 i => ∃ o, m' = .res_11_5_3_s1 o ∧ L0_11_5_3_s1.Spec.post i o
    | .req_11_5_4_s1 i => ∃ o, m' = .res_11_5_4_s1 o ∧ L0_11_5_4_s1.Spec.post i o
    | .req_13_5_10i_s1 i => ∃ o, m' = .res_13_5_10i_s1 o ∧ L0_13_5_10i_s1.Spec.post i o
    | .req_13_5_2_s2 i => ∃ o, m' = .res_13_5_2_s2 o ∧ L0_13_5_2_s2.Spec.post i o
    | .req_13_5_3_s1 i => ∃ o, m' = .res_13_5_3_s1 o ∧ L0_13_5_3_s1.Spec.post i o
    | .req_13_5_5_s1 i => ∃ o, m' = .res_13_5_5_s1 o ∧ L0_13_5_5_s1.Spec.post i o
    | .req_13_5_7_s1 i => ∃ o, m' = .res_13_5_7_s1 o ∧ L0_13_5_7_s1.Spec.post i o
    | .req_13_5_9_s1 i => ∃ o, m' = .res_13_5_9_s1 o ∧ L0_13_5_9_s1.Spec.post i o
    | .req_14_4_3_s1 i => ∃ o, m' = .res_14_4_3_s1 o ∧ L0_14_4_3_s1.Spec.post i o
    | .req_14_6_1_s1 i => ∃ o, m' = .res_14_6_1_s1 o ∧ L0_14_6_1_s1.Spec.post i o
    | .req_3_3_4_s1 i => ∃ o, m' = .res_3_3_4_s1 o ∧ L0_3_3_4_s1.Spec.post i o
    | .req_3_4_3_s1 i => ∃ o, m' = .res_3_4_3_s1 o ∧ L0_3_4_3_s1.Spec.post i o
    | .req_3_7_2_s1 i => ∃ o, m' = .res_3_7_2_s1 o ∧ L0_3_7_2_s1.Spec.post i o
    | .req_3_7_3_s1 i => ∃ o, m' = .res_3_7_3_s1 o ∧ L0_3_7_3_s1.Spec.post i o
    | .req_3_8_4_s1 i => ∃ o, m' = .res_3_8_4_s1 o ∧ L0_3_8_4_s1.Spec.post i o
    | .req_4_5_21_s1 i => ∃ o, m' = .res_4_5_21_s1 o ∧ L0_4_5_21_s1.Spec.post i o
    | .req_5_3_12_s1 i => ∃ o, m' = .res_5_3_12_s1 o ∧ L0_5_3_12_s1.Spec.post i o
    | .req_5_3_9_s2 i => ∃ o, m' = .res_5_3_9_s2 o ∧ L0_5_3_9_s2.Spec.post i o
    | .req_5_4_11_s1 i => ∃ o, m' = .res_5_4_11_s1 o ∧ L0_5_4_11_s1.Spec.post i o
    | .req_5_4_2_s1 i => ∃ o, m' = .res_5_4_2_s1 o ∧ L0_5_4_2_s1.Spec.post i o
    | .req_5_4_8_s1 i => ∃ o, m' = .res_5_4_8_s1 o ∧ L0_5_4_8_s1.Spec.post i o
    | .req_5_4_9_s1 i => ∃ o, m' = .res_5_4_9_s1 o ∧ L0_5_4_9_s1.Spec.post i o
    | .req_5_5_11_s1 i => ∃ o, m' = .res_5_5_11_s1 o ∧ L0_5_5_11_s1.Spec.post i o
    | .req_5_5_12_s1 i => ∃ o, m' = .res_5_5_12_s1 o ∧ L0_5_5_12_s1.Spec.post i o
    | .req_5_5_20_i1 i => ∃ o, m' = .res_5_5_20_i1 o ∧ L0_5_5_20_i1.Spec.post i o
    | .req_5_5_3_s1 i => ∃ o, m' = .res_5_5_3_s1 o ∧ L0_5_5_3_s1.Spec.post i o
    | .req_5_5_9_s1 i => ∃ o, m' = .res_5_5_9_s1 o ∧ L0_5_5_9_s1.Spec.post i o
    | .req_5_6_3_s1 i => ∃ o, m' = .res_5_6_3_s1 o ∧ L0_5_6_3_s1.Spec.post i o
    | .req_5_6_4i_s1 i => ∃ o, m' = .res_5_6_4i_s1 o ∧ L0_5_6_4i_s1.Spec.post i o
    | .req_5_6_5_s1 i => ∃ o, m' = .res_5_6_5_s1 o ∧ L0_5_6_5_s1.Spec.post i o
    | .req_5_7_14_s1 i => ∃ o, m' = .res_5_7_14_s1 o ∧ L0_5_7_14_s1.Spec.post i o
    | .req_5_7_9_s1 i => ∃ o, m' = .res_5_7_9_s1 o ∧ L0_5_7_9_s1.Spec.post i o
    | .req_7_3_3_s1 i => ∃ o, m' = .res_7_3_3_s1 o ∧ L0_7_3_3_s1.Spec.post i o
    | .req_8_2_2_s1 i => ∃ o, m' = .res_8_2_2_s1 o ∧ L0_8_2_2_s1.Spec.post i o
    | .req_8_2_3_s1 i => ∃ o, m' = .res_8_2_3_s1 o ∧ L0_8_2_3_s1.Spec.post i o
    | .req_8_3_2_s1 i => ∃ o, m' = .res_8_3_2_s1 o ∧ L0_8_3_2_s1.Spec.post i o
    | .req_8_3_3_s1 i => ∃ o, m' = .res_8_3_3_s1 o ∧ L0_8_3_3_s1.Spec.post i o
    | _ => False

-- ===== component ElapseMicro =====

def ElapseMicro_pre_3_3_4_s1 (i : L0_3_3_4_s1.Input) : Prop := True
def ElapseMicro_post_3_3_4_s1 (i : L0_3_3_4_s1.Input) (o : L0_3_3_4_s1.Output) : Prop := o.elapsedMicros ≤ 300000

def ElapseMicro_pre_3_4_3_s1 (i : L0_3_4_3_s1.Input) : Prop := True
def ElapseMicro_post_3_4_3_s1 (i : L0_3_4_3_s1.Input) (o : L0_3_4_3_s1.Output) : Prop := o.elapsedMicros < 250000

def ElapseMicro_pre_3_7_3_s1 (i : L0_3_7_3_s1.Input) : Prop := True
def ElapseMicro_post_3_7_3_s1 (i : L0_3_7_3_s1.Input) (o : L0_3_7_3_s1.Output) : Prop := 
  o.elapsedMicros ≤ 70000 ∧
  o.elapsedMicros ≤ 5000 ∧
  o.elapsedMicros ≤ 65000 ∧
  o.elapsedMicros ≤ o.durationBound ∧
  o.elapsedMicros ≤ o.gapBound

def ElapseMicro_pre_5_7_14_s1 (i : L0_5_7_14_s1.Input) : Prop := True
def ElapseMicro_post_5_7_14_s1 (i : L0_5_7_14_s1.Input) (o : L0_5_7_14_s1.Output) : Prop := o.elapsedMicros ≤ 21600000000 ∧ o.elapsedMicros ≥ 21599999999

def ElapseMicro_pre_8_2_3_s1 (i : L0_8_2_3_s1.Input) : Prop := True
def ElapseMicro_post_8_2_3_s1 (i : L0_8_2_3_s1.Input) (o : L0_8_2_3_s1.Output) : Prop := 
  o.elapsedMicros ≤ o.durationBound ∧ o.elapsedMicros ≤ o.gapBound

/-- Component ElapseMicro: owns 3.3.4/S1, 3.4.3/S1, 3.7.3/S1, 5.7.14/S1, 8.2.3/S1. -/
def ElapseMicroContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => ElapseMicro_pre_3_3_4_s1 i
    | .req_3_4_3_s1 i => ElapseMicro_pre_3_4_3_s1 i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => ElapseMicro_pre_3_7_3_s1 i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => ElapseMicro_pre_5_7_14_s1 i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => ElapseMicro_pre_8_2_3_s1 i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_3_4_s1 i => ∃ o, m' = .res_3_3_4_s1 o ∧ ElapseMicro_post_3_3_4_s1 i o
    | .req_3_4_3_s1 i => ∃ o, m' = .res_3_4_3_s1 o ∧ ElapseMicro_post_3_4_3_s1 i o
    | .req_3_7_3_s1 i => ∃ o, m' = .res_3_7_3_s1 o ∧ ElapseMicro_post_3_7_3_s1 i o
    | .req_5_7_14_s1 i => ∃ o, m' = .res_5_7_14_s1 o ∧ ElapseMicro_post_5_7_14_s1 i o
    | .req_8_2_3_s1 i => ∃ o, m' = .res_8_2_3_s1 o ∧ ElapseMicro_post_8_2_3_s1 i o
    | _ => m' = m

theorem trace_pre_ElapseMicro_3_3_4_s1 : ∀ i : L0_3_3_4_s1.Input, L0_3_3_4_s1.Spec.pre i → ElapseMicro_pre_3_3_4_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_3_3_4_s1 ElapseMicro_post_3_3_4_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_post_ElapseMicro_3_3_4_s1 : ∀ (i : L0_3_3_4_s1.Input) (o : L0_3_3_4_s1.Output), L0_3_3_4_s1.Spec.pre i → ElapseMicro_post_3_3_4_s1 i o → L0_3_3_4_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_3_3_4_s1 ElapseMicro_post_3_3_4_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, L0_3_3_4_s1.Spec, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_pre_ElapseMicro_3_4_3_s1 : ∀ i : L0_3_4_3_s1.Input, L0_3_4_3_s1.Spec.pre i → ElapseMicro_pre_3_4_3_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_3_4_3_s1 ElapseMicro_post_3_4_3_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_post_ElapseMicro_3_4_3_s1 : ∀ (i : L0_3_4_3_s1.Input) (o : L0_3_4_3_s1.Output), L0_3_4_3_s1.Spec.pre i → ElapseMicro_post_3_4_3_s1 i o → L0_3_4_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_3_4_3_s1 ElapseMicro_post_3_4_3_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, L0_3_4_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_pre_ElapseMicro_3_7_3_s1 : ∀ i : L0_3_7_3_s1.Input, L0_3_7_3_s1.Spec.pre i → ElapseMicro_pre_3_7_3_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_3_7_3_s1 ElapseMicro_post_3_7_3_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_post_ElapseMicro_3_7_3_s1 : ∀ (i : L0_3_7_3_s1.Input) (o : L0_3_7_3_s1.Output), L0_3_7_3_s1.Spec.pre i → ElapseMicro_post_3_7_3_s1 i o → L0_3_7_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_3_7_3_s1 ElapseMicro_post_3_7_3_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, L0_3_7_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_pre_ElapseMicro_5_7_14_s1 : ∀ i : L0_5_7_14_s1.Input, L0_5_7_14_s1.Spec.pre i → ElapseMicro_pre_5_7_14_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_5_7_14_s1 ElapseMicro_post_5_7_14_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_post_ElapseMicro_5_7_14_s1 : ∀ (i : L0_5_7_14_s1.Input) (o : L0_5_7_14_s1.Output), L0_5_7_14_s1.Spec.pre i → ElapseMicro_post_5_7_14_s1 i o → L0_5_7_14_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; done)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; omega)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; decide)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1]; grind)
  | (unfold ElapseMicro_pre_5_7_14_s1 ElapseMicro_post_5_7_14_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1, L0_5_7_14_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1])

theorem trace_pre_ElapseMicro_8_2_3_s1 : ∀ i : L0_8_2_3_s1.Input, L0_8_2_3_s1.Spec.pre i → ElapseMicro_pre_8_2_3_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; done)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; omega)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; decide)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; grind)
  | (unfold ElapseMicro_pre_8_2_3_s1 ElapseMicro_post_8_2_3_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1])

theorem trace_post_ElapseMicro_8_2_3_s1 : ∀ (i : L0_8_2_3_s1.Input) (o : L0_8_2_3_s1.Output), L0_8_2_3_s1.Spec.pre i → ElapseMicro_post_8_2_3_s1 i o → L0_8_2_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; done)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; omega)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; decide)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1]; grind)
  | (unfold ElapseMicro_pre_8_2_3_s1 ElapseMicro_post_8_2_3_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_8_2_3_s1, ElapseMicro_post_8_2_3_s1, L0_8_2_3_s1.Spec, ElapseMicro_pre_3_3_4_s1, ElapseMicro_post_3_3_4_s1, ElapseMicro_pre_3_4_3_s1, ElapseMicro_post_3_4_3_s1, ElapseMicro_pre_3_7_3_s1, ElapseMicro_post_3_7_3_s1, ElapseMicro_pre_5_7_14_s1, ElapseMicro_post_5_7_14_s1])

-- ===== component DtmfSequence =====

def DtmfSequence_pre_3_7_2_s1 (i : L0_3_7_2_s1.Input) : Prop := True
def DtmfSequence_post_3_7_2_s1 (i : L0_3_7_2_s1.Input) (o : L0_3_7_2_s1.Output) : Prop := o.terminated = true ↔ i.dtmfSequence = "***"

def DtmfSequence_pre_8_2_2_s1 (i : L0_8_2_2_s1.Input) : Prop := i.dtmfSequence.length = 3
def DtmfSequence_post_8_2_2_s1 (i : L0_8_2_2_s1.Input) (o : L0_8_2_2_s1.Output) : Prop := o.terminated = true ↔ i.dtmfSequence = "***"

def DtmfSequence_pre_8_3_3_s1 (i : L0_8_3_3_s1.Input) : Prop := True
def DtmfSequence_post_8_3_3_s1 (i : L0_8_3_3_s1.Input) (o : L0_8_3_3_s1.Output) : Prop := 
  (o.dtmfSequence = "#" ∧ 95000 ≤ o.elapsedMicros ∧ o.elapsedMicros ≤ 105000) ↔
  (i.dtmfSequence = "###" ∧ o.elapsedMicros ≤ 100000) ∧
  (o.dtmfSequence ≠ "#" → o.elapsedMicros ≤ 5000)

-- harness fallback for 3.8.4/S1 (trace `post` not proved): its contract is its L0 spec
def DtmfSequence_pre_3_8_4_s1 (i : L0_3_8_4_s1.Input) : Prop := L0_3_8_4_s1.Spec.pre i
def DtmfSequence_post_3_8_4_s1 (i : L0_3_8_4_s1.Input) (o : L0_3_8_4_s1.Output) : Prop := L0_3_8_4_s1.Spec.post i o

/-- Component DtmfSequence: owns 3.7.2/S1, 3.8.4/S1, 8.2.2/S1, 8.3.3/S1. -/
def DtmfSequenceContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => DtmfSequence_pre_3_7_2_s1 i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => DtmfSequence_pre_3_8_4_s1 i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => DtmfSequence_pre_8_2_2_s1 i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => DtmfSequence_pre_8_3_3_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_7_2_s1 i => ∃ o, m' = .res_3_7_2_s1 o ∧ DtmfSequence_post_3_7_2_s1 i o
    | .req_3_8_4_s1 i => ∃ o, m' = .res_3_8_4_s1 o ∧ DtmfSequence_post_3_8_4_s1 i o
    | .req_8_2_2_s1 i => ∃ o, m' = .res_8_2_2_s1 o ∧ DtmfSequence_post_8_2_2_s1 i o
    | .req_8_3_3_s1 i => ∃ o, m' = .res_8_3_3_s1 o ∧ DtmfSequence_post_8_3_3_s1 i o
    | _ => m' = m

theorem trace_pre_DtmfSequence_3_7_2_s1 : ∀ i : L0_3_7_2_s1.Input, L0_3_7_2_s1.Spec.pre i → DtmfSequence_pre_3_7_2_s1 i := by
  intros
  first
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; done)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; omega)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; decide)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; grind)
  | (unfold DtmfSequence_pre_3_7_2_s1 DtmfSequence_post_3_7_2_s1 at *; simp_all; done)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1])

theorem trace_post_DtmfSequence_3_7_2_s1 : ∀ (i : L0_3_7_2_s1.Input) (o : L0_3_7_2_s1.Output), L0_3_7_2_s1.Spec.pre i → DtmfSequence_post_3_7_2_s1 i o → L0_3_7_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; done)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; omega)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; decide)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; grind)
  | (unfold DtmfSequence_pre_3_7_2_s1 DtmfSequence_post_3_7_2_s1 at *; simp_all; done)
  | (simp_all [DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, L0_3_7_2_s1.Spec, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1])

theorem trace_pre_DtmfSequence_3_8_4_s1 : ∀ i : L0_3_8_4_s1.Input, L0_3_8_4_s1.Spec.pre i → DtmfSequence_pre_3_8_4_s1 i := by
  intro i h
  exact h

theorem trace_post_DtmfSequence_3_8_4_s1 : ∀ (i : L0_3_8_4_s1.Input) (o : L0_3_8_4_s1.Output), L0_3_8_4_s1.Spec.pre i → DtmfSequence_post_3_8_4_s1 i o → L0_3_8_4_s1.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_DtmfSequence_8_2_2_s1 : ∀ i : L0_8_2_2_s1.Input, L0_8_2_2_s1.Spec.pre i → DtmfSequence_pre_8_2_2_s1 i := by
  intros
  first
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; done)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; omega)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; decide)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; grind)
  | (unfold DtmfSequence_pre_8_2_2_s1 DtmfSequence_post_8_2_2_s1 at *; simp_all; done)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1])

theorem trace_post_DtmfSequence_8_2_2_s1 : ∀ (i : L0_8_2_2_s1.Input) (o : L0_8_2_2_s1.Output), L0_8_2_2_s1.Spec.pre i → DtmfSequence_post_8_2_2_s1 i o → L0_8_2_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; done)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; omega)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; decide)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; grind)
  | (unfold DtmfSequence_pre_8_2_2_s1 DtmfSequence_post_8_2_2_s1 at *; simp_all; done)
  | (simp_all [DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, L0_8_2_2_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1])

theorem trace_pre_DtmfSequence_8_3_3_s1 : ∀ i : L0_8_3_3_s1.Input, L0_8_3_3_s1.Spec.pre i → DtmfSequence_pre_8_3_3_s1 i := by
  intros
  first
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; done)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; omega)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; decide)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; grind)
  | (unfold DtmfSequence_pre_8_3_3_s1 DtmfSequence_post_8_3_3_s1 at *; simp_all; done)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1])

theorem trace_post_DtmfSequence_8_3_3_s1 : ∀ (i : L0_8_3_3_s1.Input) (o : L0_8_3_3_s1.Output), L0_8_3_3_s1.Spec.pre i → DtmfSequence_post_8_3_3_s1 i o → L0_8_3_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; done)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; omega)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; decide)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1]; grind)
  | (unfold DtmfSequence_pre_8_3_3_s1 DtmfSequence_post_8_3_3_s1 at *; simp_all; done)
  | (simp_all [DtmfSequence_pre_8_3_3_s1, DtmfSequence_post_8_3_3_s1, L0_8_3_3_s1.Spec, DtmfSequence_pre_3_7_2_s1, DtmfSequence_post_3_7_2_s1, DtmfSequence_pre_8_2_2_s1, DtmfSequence_post_8_2_2_s1, DtmfSequence_pre_3_8_4_s1, DtmfSequence_post_3_8_4_s1])

-- ===== component Mobile =====

def Mobile_pre_11_3_12_s1 (i : L0_11_3_12_s1.Input) : Prop := True
def Mobile_post_11_3_12_s1 (i : L0_11_3_12_s1.Input) (o : L0_11_3_12_s1.Output) : Prop := 
  o.mobileId = i.mobileId ∧
  (o.success = true ↔ o.mobileId ≠ 0) ∧
  (o.success = false → o.mobileId = 0)

def Mobile_pre_11_3_8_s1 (i : L0_11_3_8_s1.Input) : Prop := i.mobileNumber ≠ ""
def Mobile_post_11_3_8_s1 (i : L0_11_3_8_s1.Input) (o : L0_11_3_8_s1.Output) : Prop := 
  o.isValid = true ↔
  (i.mobileNumber.toList.all Char.isDigit = true) ∧
  (i.mobileNumber.length = 10)

def Mobile_pre_11_3_9_s1 (i : L0_11_3_9_s1.Input) : Prop := i.mobileNumber ≠ ""
def Mobile_post_11_3_9_s1 (i : L0_11_3_9_s1.Input) (o : L0_11_3_9_s1.Output) : Prop := 
  (o.success = true ↔
    i.mobileNumber.toList.all Char.isDigit = true) ∧
  (o.success = false → o.message = "Invalid mobile number")

/-- Component Mobile: owns 11.3.12/S1, 11.3.8/S1, 11.3.9/S1. -/
def MobileContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => Mobile_pre_11_3_12_s1 i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => Mobile_pre_11_3_8_s1 i
    | .req_11_3_9_s1 i => Mobile_pre_11_3_9_s1 i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_11_3_12_s1 i => ∃ o, m' = .res_11_3_12_s1 o ∧ Mobile_post_11_3_12_s1 i o
    | .req_11_3_8_s1 i => ∃ o, m' = .res_11_3_8_s1 o ∧ Mobile_post_11_3_8_s1 i o
    | .req_11_3_9_s1 i => ∃ o, m' = .res_11_3_9_s1 o ∧ Mobile_post_11_3_9_s1 i o
    | _ => m' = m

theorem trace_pre_Mobile_11_3_12_s1 : ∀ i : L0_11_3_12_s1.Input, L0_11_3_12_s1.Spec.pre i → Mobile_pre_11_3_12_s1 i := by
  intros
  first
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; done)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; omega)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; decide)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; grind)
  | (unfold Mobile_pre_11_3_12_s1 Mobile_post_11_3_12_s1 at *; simp_all; done)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1])

theorem trace_post_Mobile_11_3_12_s1 : ∀ (i : L0_11_3_12_s1.Input) (o : L0_11_3_12_s1.Output), L0_11_3_12_s1.Spec.pre i → Mobile_post_11_3_12_s1 i o → L0_11_3_12_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; done)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; omega)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; decide)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; grind)
  | (unfold Mobile_pre_11_3_12_s1 Mobile_post_11_3_12_s1 at *; simp_all; done)
  | (simp_all [Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, L0_11_3_12_s1.Spec, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1])

theorem trace_pre_Mobile_11_3_8_s1 : ∀ i : L0_11_3_8_s1.Input, L0_11_3_8_s1.Spec.pre i → Mobile_pre_11_3_8_s1 i := by
  intros
  first
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; done)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; omega)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; decide)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; grind)
  | (unfold Mobile_pre_11_3_8_s1 Mobile_post_11_3_8_s1 at *; simp_all; done)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1])

theorem trace_post_Mobile_11_3_8_s1 : ∀ (i : L0_11_3_8_s1.Input) (o : L0_11_3_8_s1.Output), L0_11_3_8_s1.Spec.pre i → Mobile_post_11_3_8_s1 i o → L0_11_3_8_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; done)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; omega)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; decide)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1]; grind)
  | (unfold Mobile_pre_11_3_8_s1 Mobile_post_11_3_8_s1 at *; simp_all; done)
  | (simp_all [Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1, L0_11_3_8_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1])

theorem trace_pre_Mobile_11_3_9_s1 : ∀ i : L0_11_3_9_s1.Input, L0_11_3_9_s1.Spec.pre i → Mobile_pre_11_3_9_s1 i := by
  intros
  first
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; done)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; omega)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; decide)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; grind)
  | (unfold Mobile_pre_11_3_9_s1 Mobile_post_11_3_9_s1 at *; simp_all; done)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1])

theorem trace_post_Mobile_11_3_9_s1 : ∀ (i : L0_11_3_9_s1.Input) (o : L0_11_3_9_s1.Output), L0_11_3_9_s1.Spec.pre i → Mobile_post_11_3_9_s1 i o → L0_11_3_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; done)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; omega)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; decide)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1]; grind)
  | (unfold Mobile_pre_11_3_9_s1 Mobile_post_11_3_9_s1 at *; simp_all; done)
  | (simp_all [Mobile_pre_11_3_9_s1, Mobile_post_11_3_9_s1, L0_11_3_9_s1.Spec, Mobile_pre_11_3_12_s1, Mobile_post_11_3_12_s1, Mobile_pre_11_3_8_s1, Mobile_post_11_3_8_s1])

-- ===== component Network =====

def Network_pre_10_5_1_s1 (i : L0_10_5_1_s1.Input) : Prop := True
def Network_post_10_5_1_s1 (i : L0_10_5_1_s1.Input) (o : L0_10_5_1_s1.Output) : Prop := 
  (o.selectedNetwork.isSome ↔ i.automaticSelection) ∧
  (o.networksDisplayed.length ≤ i.sim.networks.length) ∧
  (∀ n ∈ o.networksDisplayed, n ∈ i.sim.networks) ∧
  o.networksDisplayed.length ≤ 100 ∧
  List.Pairwise (fun a b => a.priority ≥ b.priority) o.networksDisplayed

def Network_pre_5_4_2_s1 (i : L0_5_4_2_s1.Input) : Prop := i.networkRegistration = true
def Network_post_5_4_2_s1 (i : L0_5_4_2_s1.Input) (o : L0_5_4_2_s1.Output) : Prop := o.cabId = i.cabId ∧ o.networkRegistered = true

def Network_pre_5_6_3_s1 (i : L0_5_6_3_s1.Input) : Prop := i.networkSelection ≠ "" ∧ i.networkSelection ≠ i.network
def Network_post_5_6_3_s1 (i : L0_5_6_3_s1.Input) (o : L0_5_6_3_s1.Output) : Prop := 
  (o.registered = true ↔ i.networkSelection = o.network) ∧
  (o.registered = false →
   (i.networkSelection = i.network ∧ o.network = i.network) ∨
   (i.networkSelection ≠ i.network ∧ o.network = i.networkSelection))

def Network_pre_5_6_5_s1 (i : L0_5_6_5_s1.Input) : Prop := i.cabRadioConfig = "Manual"
def Network_post_5_6_5_s1 (i : L0_5_6_5_s1.Input) (o : L0_5_6_5_s1.Output) : Prop := o.registered = true ∧ o.network = "RequiredNetwork"

def Network_pre_5_7_9_s1 (i : L0_5_7_9_s1.Input) : Prop := i.simIntegrated = true ∧ i.maintenanceStaff = false
def Network_post_5_7_9_s1 (i : L0_5_7_9_s1.Input) (o : L0_5_7_9_s1.Output) : Prop := 
  o.simIntegrated = i.simIntegrated ∧ (o.simIntegrated = false ↔ i.maintenanceStaff = true)

/-- Component Network: owns 10.5.1/S1, 5.4.2/S1, 5.6.3/S1, 5.6.5/S1, 5.7.9/S1. -/
def NetworkContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => Network_pre_10_5_1_s1 i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => Network_pre_5_4_2_s1 i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => Network_pre_5_6_3_s1 i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => Network_pre_5_6_5_s1 i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => Network_pre_5_7_9_s1 i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_10_5_1_s1 i => ∃ o, m' = .res_10_5_1_s1 o ∧ Network_post_10_5_1_s1 i o
    | .req_5_4_2_s1 i => ∃ o, m' = .res_5_4_2_s1 o ∧ Network_post_5_4_2_s1 i o
    | .req_5_6_3_s1 i => ∃ o, m' = .res_5_6_3_s1 o ∧ Network_post_5_6_3_s1 i o
    | .req_5_6_5_s1 i => ∃ o, m' = .res_5_6_5_s1 o ∧ Network_post_5_6_5_s1 i o
    | .req_5_7_9_s1 i => ∃ o, m' = .res_5_7_9_s1 o ∧ Network_post_5_7_9_s1 i o
    | _ => m' = m

theorem trace_pre_Network_10_5_1_s1 : ∀ i : L0_10_5_1_s1.Input, L0_10_5_1_s1.Spec.pre i → Network_pre_10_5_1_s1 i := by
  intros
  first
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_10_5_1_s1 Network_post_10_5_1_s1 at *; simp_all; done)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_post_Network_10_5_1_s1 : ∀ (i : L0_10_5_1_s1.Input) (o : L0_10_5_1_s1.Output), L0_10_5_1_s1.Spec.pre i → Network_post_10_5_1_s1 i o → L0_10_5_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_10_5_1_s1 Network_post_10_5_1_s1 at *; simp_all; done)
  | (simp_all [Network_pre_10_5_1_s1, Network_post_10_5_1_s1, L0_10_5_1_s1.Spec, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_pre_Network_5_4_2_s1 : ∀ i : L0_5_4_2_s1.Input, L0_5_4_2_s1.Spec.pre i → Network_pre_5_4_2_s1 i := by
  intros
  first
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_5_4_2_s1 Network_post_5_4_2_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_post_Network_5_4_2_s1 : ∀ (i : L0_5_4_2_s1.Input) (o : L0_5_4_2_s1.Output), L0_5_4_2_s1.Spec.pre i → Network_post_5_4_2_s1 i o → L0_5_4_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_5_4_2_s1 Network_post_5_4_2_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_4_2_s1, Network_post_5_4_2_s1, L0_5_4_2_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_pre_Network_5_6_3_s1 : ∀ i : L0_5_6_3_s1.Input, L0_5_6_3_s1.Spec.pre i → Network_pre_5_6_3_s1 i := by
  intros
  first
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_5_6_3_s1 Network_post_5_6_3_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_post_Network_5_6_3_s1 : ∀ (i : L0_5_6_3_s1.Input) (o : L0_5_6_3_s1.Output), L0_5_6_3_s1.Spec.pre i → Network_post_5_6_3_s1 i o → L0_5_6_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_5_6_3_s1 Network_post_5_6_3_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_6_3_s1, Network_post_5_6_3_s1, L0_5_6_3_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_pre_Network_5_6_5_s1 : ∀ i : L0_5_6_5_s1.Input, L0_5_6_5_s1.Spec.pre i → Network_pre_5_6_5_s1 i := by
  intros
  first
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_5_6_5_s1 Network_post_5_6_5_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_post_Network_5_6_5_s1 : ∀ (i : L0_5_6_5_s1.Input) (o : L0_5_6_5_s1.Output), L0_5_6_5_s1.Spec.pre i → Network_post_5_6_5_s1 i o → L0_5_6_5_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; done)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; omega)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; decide)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1]; grind)
  | (unfold Network_pre_5_6_5_s1 Network_post_5_6_5_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_6_5_s1, Network_post_5_6_5_s1, L0_5_6_5_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_7_9_s1, Network_post_5_7_9_s1])

theorem trace_pre_Network_5_7_9_s1 : ∀ i : L0_5_7_9_s1.Input, L0_5_7_9_s1.Spec.pre i → Network_pre_5_7_9_s1 i := by
  intros
  first
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; done)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; omega)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; decide)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; grind)
  | (unfold Network_pre_5_7_9_s1 Network_post_5_7_9_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1])

theorem trace_post_Network_5_7_9_s1 : ∀ (i : L0_5_7_9_s1.Input) (o : L0_5_7_9_s1.Output), L0_5_7_9_s1.Spec.pre i → Network_post_5_7_9_s1 i o → L0_5_7_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; done)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; omega)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; decide)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1]; grind)
  | (unfold Network_pre_5_7_9_s1 Network_post_5_7_9_s1 at *; simp_all; done)
  | (simp_all [Network_pre_5_7_9_s1, Network_post_5_7_9_s1, L0_5_7_9_s1.Spec, Network_pre_10_5_1_s1, Network_post_10_5_1_s1, Network_pre_5_4_2_s1, Network_post_5_4_2_s1, Network_pre_5_6_3_s1, Network_post_5_6_3_s1, Network_pre_5_6_5_s1, Network_post_5_6_5_s1])

-- ===== component Functional =====

def Functional_pre_11_3_15_s1 (i : L0_11_3_15_s1.Input) : Prop := i.registered
def Functional_post_11_3_15_s1 (i : L0_11_3_15_s1.Input) (o : L0_11_3_15_s1.Output) : Prop := o.deregistered = false ∧ (o.deregistered = true ↔ i.registered = false)

def Functional_pre_14_6_1_s1 (i : L0_14_6_1_s1.Input) : Prop := i.isRegistered
def Functional_post_14_6_1_s1 (i : L0_14_6_1_s1.Input) (o : L0_14_6_1_s1.Output) : Prop := o.joinedGroup ↔ (i.functionalNumber ≠ "" ∧ ∃ gn ∈ i.groupMembers, gn = i.functionalNumber)

def Functional_pre_5_3_9_s2 (i : L0_5_3_9_s2.Input) : Prop := True
def Functional_post_5_3_9_s2 (i : L0_5_3_9_s2.Input) (o : L0_5_3_9_s2.Output) : Prop := 
  o.contacted = i.functionalNumbers ∧
  o.contacted.length = i.functionalNumbers.length ∧
  ∀ fn ∈ o.contacted, ∃ fn' ∈ i.functionalNumbers, fn.number = fn'.number

def Functional_pre_5_4_11_s1 (i : L0_5_4_11_s1.Input) : Prop := True
def Functional_post_5_4_11_s1 (i : L0_5_4_11_s1.Input) (o : L0_5_4_11_s1.Output) : Prop := 
  o.registeredFunctions = i.registeredFunctions ∧
  (o.registeredFunctions.length = i.registeredFunctions.length ∧
   ∀ f ∈ o.registeredFunctions, f ∈ i.registeredFunctions)

def Functional_pre_5_4_9_s1 (i : L0_5_4_9_s1.Input) : Prop := i.registered
def Functional_post_5_4_9_s1 (i : L0_5_4_9_s1.Input) (o : L0_5_4_9_s1.Output) : Prop := 
  (o.sent = true ↔
    (i.activation ∧ ∃ f ∈ i.functions, f = "additional_on_train_function") ∨
    (¬i.activation ∧ o.sent = false)) ∧
  (o.message = "USSD message sent" ↔ o.sent = true)

-- harness fallback for 7.3.3/S1 (no valid contract from the model): its contract is its L0 spec
def Functional_pre_7_3_3_s1 (i : L0_7_3_3_s1.Input) : Prop := L0_7_3_3_s1.Spec.pre i
def Functional_post_7_3_3_s1 (i : L0_7_3_3_s1.Input) (o : L0_7_3_3_s1.Output) : Prop := L0_7_3_3_s1.Spec.post i o

/-- Component Functional: owns 11.3.15/S1, 14.6.1/S1, 5.3.9/S2, 5.4.11/S1, 5.4.9/S1, 7.3.3/S1. -/
def FunctionalContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => Functional_pre_11_3_15_s1 i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => Functional_pre_14_6_1_s1 i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => Functional_pre_5_3_9_s2 i
    | .req_5_4_11_s1 i => Functional_pre_5_4_11_s1 i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => Functional_pre_5_4_9_s1 i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => Functional_pre_7_3_3_s1 i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_11_3_15_s1 i => ∃ o, m' = .res_11_3_15_s1 o ∧ Functional_post_11_3_15_s1 i o
    | .req_14_6_1_s1 i => ∃ o, m' = .res_14_6_1_s1 o ∧ Functional_post_14_6_1_s1 i o
    | .req_5_3_9_s2 i => ∃ o, m' = .res_5_3_9_s2 o ∧ Functional_post_5_3_9_s2 i o
    | .req_5_4_11_s1 i => ∃ o, m' = .res_5_4_11_s1 o ∧ Functional_post_5_4_11_s1 i o
    | .req_5_4_9_s1 i => ∃ o, m' = .res_5_4_9_s1 o ∧ Functional_post_5_4_9_s1 i o
    | .req_7_3_3_s1 i => ∃ o, m' = .res_7_3_3_s1 o ∧ Functional_post_7_3_3_s1 i o
    | _ => m' = m

theorem trace_pre_Functional_11_3_15_s1 : ∀ i : L0_11_3_15_s1.Input, L0_11_3_15_s1.Spec.pre i → Functional_pre_11_3_15_s1 i := by
  intros
  first
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_11_3_15_s1 Functional_post_11_3_15_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_post_Functional_11_3_15_s1 : ∀ (i : L0_11_3_15_s1.Input) (o : L0_11_3_15_s1.Output), L0_11_3_15_s1.Spec.pre i → Functional_post_11_3_15_s1 i o → L0_11_3_15_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_11_3_15_s1 Functional_post_11_3_15_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, L0_11_3_15_s1.Spec, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_pre_Functional_14_6_1_s1 : ∀ i : L0_14_6_1_s1.Input, L0_14_6_1_s1.Spec.pre i → Functional_pre_14_6_1_s1 i := by
  intros
  first
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_14_6_1_s1 Functional_post_14_6_1_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_post_Functional_14_6_1_s1 : ∀ (i : L0_14_6_1_s1.Input) (o : L0_14_6_1_s1.Output), L0_14_6_1_s1.Spec.pre i → Functional_post_14_6_1_s1 i o → L0_14_6_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_14_6_1_s1 Functional_post_14_6_1_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, L0_14_6_1_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_pre_Functional_5_3_9_s2 : ∀ i : L0_5_3_9_s2.Input, L0_5_3_9_s2.Spec.pre i → Functional_pre_5_3_9_s2 i := by
  intros
  first
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_5_3_9_s2 Functional_post_5_3_9_s2 at *; simp_all; done)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_post_Functional_5_3_9_s2 : ∀ (i : L0_5_3_9_s2.Input) (o : L0_5_3_9_s2.Output), L0_5_3_9_s2.Spec.pre i → Functional_post_5_3_9_s2 i o → L0_5_3_9_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_5_3_9_s2 Functional_post_5_3_9_s2 at *; simp_all; done)
  | (simp_all [Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, L0_5_3_9_s2.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_pre_Functional_5_4_11_s1 : ∀ i : L0_5_4_11_s1.Input, L0_5_4_11_s1.Spec.pre i → Functional_pre_5_4_11_s1 i := by
  intros
  first
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_5_4_11_s1 Functional_post_5_4_11_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_post_Functional_5_4_11_s1 : ∀ (i : L0_5_4_11_s1.Input) (o : L0_5_4_11_s1.Output), L0_5_4_11_s1.Spec.pre i → Functional_post_5_4_11_s1 i o → L0_5_4_11_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_5_4_11_s1 Functional_post_5_4_11_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, L0_5_4_11_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_pre_Functional_5_4_9_s1 : ∀ i : L0_5_4_9_s1.Input, L0_5_4_9_s1.Spec.pre i → Functional_pre_5_4_9_s1 i := by
  intros
  first
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_5_4_9_s1 Functional_post_5_4_9_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_post_Functional_5_4_9_s1 : ∀ (i : L0_5_4_9_s1.Input) (o : L0_5_4_9_s1.Output), L0_5_4_9_s1.Spec.pre i → Functional_post_5_4_9_s1 i o → L0_5_4_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; done)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; omega)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; decide)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1]; grind)
  | (unfold Functional_pre_5_4_9_s1 Functional_post_5_4_9_s1 at *; simp_all; done)
  | (simp_all [Functional_pre_5_4_9_s1, Functional_post_5_4_9_s1, L0_5_4_9_s1.Spec, Functional_pre_11_3_15_s1, Functional_post_11_3_15_s1, Functional_pre_14_6_1_s1, Functional_post_14_6_1_s1, Functional_pre_5_3_9_s2, Functional_post_5_3_9_s2, Functional_pre_5_4_11_s1, Functional_post_5_4_11_s1, Functional_pre_7_3_3_s1, Functional_post_7_3_3_s1])

theorem trace_pre_Functional_7_3_3_s1 : ∀ i : L0_7_3_3_s1.Input, L0_7_3_3_s1.Spec.pre i → Functional_pre_7_3_3_s1 i := by
  intro i h
  exact h

theorem trace_post_Functional_7_3_3_s1 : ∀ (i : L0_7_3_3_s1.Input) (o : L0_7_3_3_s1.Output), L0_7_3_3_s1.Spec.pre i → Functional_post_7_3_3_s1 i o → L0_7_3_3_s1.Spec.post i o := by
  intro i o _ h
  exact h

-- ===== component Call =====

def Call_pre_11_5_3_s1 (i : L0_11_5_3_s1.Input) : Prop := i.callingPartyFunctionalNumber = none ∨ ¬i.callingPartyIsRegistered
def Call_post_11_5_3_s1 (i : L0_11_5_3_s1.Input) (o : L0_11_5_3_s1.Output) : Prop := 
  (o.displayedCLI = i.callingPartyCLI ↔ 
    (i.callingPartyFunctionalNumber = none ∨ ¬i.callingPartyIsRegistered))

def Call_pre_11_5_4_s1 (i : L0_11_5_4_s1.Input) : Prop := i.callingPartyNumber ≠ ""
def Call_post_11_5_4_s1 (i : L0_11_5_4_s1.Input) (o : L0_11_5_4_s1.Output) : Prop := o.calledPartyNumber = i.callingPartyNumber ∧ (o.calledPartyNumber ≠ i.callingPartyNumber → o.calledPartyNumber = "0000000000")

def Call_pre_13_5_3_s1 (i : L0_13_5_3_s1.Input) : Prop := i.emergency
def Call_post_13_5_3_s1 (i : L0_13_5_3_s1.Input) (o : L0_13_5_3_s1.Output) : Prop := o.confirmed = i.emergency

def Call_pre_14_4_3_s1 (i : L0_14_4_3_s1.Input) : Prop := i.initiatingCall
def Call_post_14_4_3_s1 (i : L0_14_4_3_s1.Input) (o : L0_14_4_3_s1.Output) : Prop := 
  (o.allowedToInitiate = true ↔
    (i.shuntingTeamLeader = true ∧ i.inShuntingMode = false)) ∨
    (o.allowedToInitiate = false ↔
    (i.shuntingTeamLeader = false ∨ i.inShuntingMode = true))

def Call_pre_4_5_21_s1 (i : L0_4_5_21_s1.Input) : Prop := i.callType = "call1" ∨ i.callType = "call2" ∨ i.callType = "call3"
def Call_post_4_5_21_s1 (i : L0_4_5_21_s1.Input) (o : L0_4_5_21_s1.Output) : Prop := 
  o.requiredBatteryCapacity = 100 * i.transmitDutyCycle + 20 * i.receiveDutyCycle ↔ 
  (i.callType = "call1" → i.transmitDutyCycle = 30 ∧ i.receiveDutyCycle = 20) ∧ 
  (i.callType = "call2" → i.transmitDutyCycle = 40 ∧ i.receiveDutyCycle = 10) ∧ 
  (i.callType = "call3" → i.transmitDutyCycle = 50 ∧ i.receiveDutyCycle = 30)

def Call_pre_5_5_12_s1 (i : L0_5_5_12_s1.Input) : Prop := i.callNumber ≠ ""
def Call_post_5_5_12_s1 (i : L0_5_5_12_s1.Input) (o : L0_5_5_12_s1.Output) : Prop := 
  (o.callInitiated = true ↔
    (i.callType = none → o.callType = "voice") ∧
    (i.callType ≠ none → o.callType = i.callType.get!))

def Call_pre_5_5_20_i1 (i : L0_5_5_20_i1.Input) : Prop := i.onGoingCall = true ∧ i.incomingCall = true
def Call_post_5_5_20_i1 (i : L0_5_5_20_i1.Input) (o : L0_5_5_20_i1.Output) : Prop := 
  o.onGoingCall = i.onGoingCall ∧ o.incomingCall = i.incomingCall ∧ o.handling = true

def Call_pre_5_5_3_s1 (i : L0_5_5_3_s1.Input) : Prop := i.driver ≠ ""
def Call_post_5_5_3_s1 (i : L0_5_5_3_s1.Input) (o : L0_5_5_3_s1.Output) : Prop := 
  (∀ c ∈ o.calls, c ∈ i.calls ∧ (c.status = "terminated" ↔ c.driver = i.driver)) ∧
  o.calls.length = i.calls.length

def Call_pre_5_5_9_s1 (i : L0_5_5_9_s1.Input) : Prop := i.selectedNumber.isSome
def Call_post_5_5_9_s1 (i : L0_5_5_9_s1.Input) (o : L0_5_5_9_s1.Output) : Prop := o.callInitiated = true ∧ o.callsInProgress = i.callsInProgress + 1

def Call_pre_5_6_4i_s1 (i : L0_5_6_4i_s1.Input) : Prop := i.directedNetworkSelection = true ∧ i.ongoingVoiceCalls = true
def Call_post_5_6_4i_s1 (i : L0_5_6_4i_s1.Input) (o : L0_5_6_4i_s1.Output) : Prop := 
  (o.audibleIndication = true ↔ i.directedNetworkSelection = true) ∧
  (o.visualIndication = true ↔ i.directedNetworkSelection = true) ∧
  (o.networkChangeDeferred = true ↔
   (i.directedNetworkSelection = true ∧ i.ongoingVoiceCalls = true))

def Call_pre_8_3_2_s1 (i : L0_8_3_2_s1.Input) : Prop := 
  i.callerType ≠ "originator" ∧ i.callerType ≠ "joiner" ∧
  i.callerType ≠ "re-joiner" ∧ i.callerType ≠ "first-time speaker"

def Call_post_8_3_2_s1 (i : L0_8_3_2_s1.Input) (o : L0_8_3_2_s1.Output) : Prop := 
  o.muted = true ∧ (i.callerType = "speaker" → o.muted = true)

/-- Component Call: owns 11.5.3/S1, 11.5.4/S1, 13.5.3/S1, 14.4.3/S1, 4.5.21/S1, 5.5.12/S1, 5.5.20/I1, 5.5.3/S1, 5.5.9/S1, 5.6.4i/S1, 8.3.2/S1. -/
def CallContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => Call_pre_11_5_3_s1 i
    | .req_11_5_4_s1 i => Call_pre_11_5_4_s1 i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => Call_pre_13_5_3_s1 i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => Call_pre_14_4_3_s1 i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => Call_pre_4_5_21_s1 i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => Call_pre_5_5_12_s1 i
    | .req_5_5_20_i1 i => Call_pre_5_5_20_i1 i
    | .req_5_5_3_s1 i => Call_pre_5_5_3_s1 i
    | .req_5_5_9_s1 i => Call_pre_5_5_9_s1 i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => Call_pre_5_6_4i_s1 i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => Call_pre_8_3_2_s1 i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_11_5_3_s1 i => ∃ o, m' = .res_11_5_3_s1 o ∧ Call_post_11_5_3_s1 i o
    | .req_11_5_4_s1 i => ∃ o, m' = .res_11_5_4_s1 o ∧ Call_post_11_5_4_s1 i o
    | .req_13_5_3_s1 i => ∃ o, m' = .res_13_5_3_s1 o ∧ Call_post_13_5_3_s1 i o
    | .req_14_4_3_s1 i => ∃ o, m' = .res_14_4_3_s1 o ∧ Call_post_14_4_3_s1 i o
    | .req_4_5_21_s1 i => ∃ o, m' = .res_4_5_21_s1 o ∧ Call_post_4_5_21_s1 i o
    | .req_5_5_12_s1 i => ∃ o, m' = .res_5_5_12_s1 o ∧ Call_post_5_5_12_s1 i o
    | .req_5_5_20_i1 i => ∃ o, m' = .res_5_5_20_i1 o ∧ Call_post_5_5_20_i1 i o
    | .req_5_5_3_s1 i => ∃ o, m' = .res_5_5_3_s1 o ∧ Call_post_5_5_3_s1 i o
    | .req_5_5_9_s1 i => ∃ o, m' = .res_5_5_9_s1 o ∧ Call_post_5_5_9_s1 i o
    | .req_5_6_4i_s1 i => ∃ o, m' = .res_5_6_4i_s1 o ∧ Call_post_5_6_4i_s1 i o
    | .req_8_3_2_s1 i => ∃ o, m' = .res_8_3_2_s1 o ∧ Call_post_8_3_2_s1 i o
    | _ => m' = m

theorem trace_pre_Call_11_5_3_s1 : ∀ i : L0_11_5_3_s1.Input, L0_11_5_3_s1.Spec.pre i → Call_pre_11_5_3_s1 i := by
  intros
  first
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_11_5_3_s1 Call_post_11_5_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_11_5_3_s1 : ∀ (i : L0_11_5_3_s1.Input) (o : L0_11_5_3_s1.Output), L0_11_5_3_s1.Spec.pre i → Call_post_11_5_3_s1 i o → L0_11_5_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_11_5_3_s1 Call_post_11_5_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_11_5_3_s1, Call_post_11_5_3_s1, L0_11_5_3_s1.Spec, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_11_5_4_s1 : ∀ i : L0_11_5_4_s1.Input, L0_11_5_4_s1.Spec.pre i → Call_pre_11_5_4_s1 i := by
  intros
  first
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_11_5_4_s1 Call_post_11_5_4_s1 at *; simp_all; done)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_11_5_4_s1 : ∀ (i : L0_11_5_4_s1.Input) (o : L0_11_5_4_s1.Output), L0_11_5_4_s1.Spec.pre i → Call_post_11_5_4_s1 i o → L0_11_5_4_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_11_5_4_s1 Call_post_11_5_4_s1 at *; simp_all; done)
  | (simp_all [Call_pre_11_5_4_s1, Call_post_11_5_4_s1, L0_11_5_4_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_13_5_3_s1 : ∀ i : L0_13_5_3_s1.Input, L0_13_5_3_s1.Spec.pre i → Call_pre_13_5_3_s1 i := by
  intros
  first
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_13_5_3_s1 Call_post_13_5_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_13_5_3_s1 : ∀ (i : L0_13_5_3_s1.Input) (o : L0_13_5_3_s1.Output), L0_13_5_3_s1.Spec.pre i → Call_post_13_5_3_s1 i o → L0_13_5_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_13_5_3_s1 Call_post_13_5_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_13_5_3_s1, Call_post_13_5_3_s1, L0_13_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_14_4_3_s1 : ∀ i : L0_14_4_3_s1.Input, L0_14_4_3_s1.Spec.pre i → Call_pre_14_4_3_s1 i := by
  intros
  first
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_14_4_3_s1 Call_post_14_4_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_14_4_3_s1 : ∀ (i : L0_14_4_3_s1.Input) (o : L0_14_4_3_s1.Output), L0_14_4_3_s1.Spec.pre i → Call_post_14_4_3_s1 i o → L0_14_4_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_14_4_3_s1 Call_post_14_4_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_14_4_3_s1, Call_post_14_4_3_s1, L0_14_4_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_4_5_21_s1 : ∀ i : L0_4_5_21_s1.Input, L0_4_5_21_s1.Spec.pre i → Call_pre_4_5_21_s1 i := by
  intros
  first
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; done)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; omega)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; decide)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; grind)
  | (unfold Call_pre_4_5_21_s1 Call_post_4_5_21_s1 at *; simp_all; done)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType])

theorem trace_post_Call_4_5_21_s1 : ∀ (i : L0_4_5_21_s1.Input) (o : L0_4_5_21_s1.Output), L0_4_5_21_s1.Spec.pre i → Call_post_4_5_21_s1 i o → L0_4_5_21_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; done)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; omega)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; decide)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType]; grind)
  | (unfold Call_pre_4_5_21_s1 Call_post_4_5_21_s1 at *; simp_all; done)
  | (simp_all [Call_pre_4_5_21_s1, Call_post_4_5_21_s1, L0_4_5_21_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_4_5_21_s1.checkCallType])

theorem trace_pre_Call_5_5_12_s1 : ∀ i : L0_5_5_12_s1.Input, L0_5_5_12_s1.Spec.pre i → Call_pre_5_5_12_s1 i := by
  intros
  first
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_12_s1 Call_post_5_5_12_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_5_5_12_s1 : ∀ (i : L0_5_5_12_s1.Input) (o : L0_5_5_12_s1.Output), L0_5_5_12_s1.Spec.pre i → Call_post_5_5_12_s1 i o → L0_5_5_12_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_12_s1 Call_post_5_5_12_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_12_s1, Call_post_5_5_12_s1, L0_5_5_12_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_5_5_20_i1 : ∀ i : L0_5_5_20_i1.Input, L0_5_5_20_i1.Spec.pre i → Call_pre_5_5_20_i1 i := by
  intros
  first
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_20_i1 Call_post_5_5_20_i1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_5_5_20_i1 : ∀ (i : L0_5_5_20_i1.Input) (o : L0_5_5_20_i1.Output), L0_5_5_20_i1.Spec.pre i → Call_post_5_5_20_i1 i o → L0_5_5_20_i1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_20_i1 Call_post_5_5_20_i1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_20_i1, Call_post_5_5_20_i1, L0_5_5_20_i1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_5_5_3_s1 : ∀ i : L0_5_5_3_s1.Input, L0_5_5_3_s1.Spec.pre i → Call_pre_5_5_3_s1 i := by
  intros
  first
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_3_s1 Call_post_5_5_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_5_5_3_s1 : ∀ (i : L0_5_5_3_s1.Input) (o : L0_5_5_3_s1.Output), L0_5_5_3_s1.Spec.pre i → Call_post_5_5_3_s1 i o → L0_5_5_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_3_s1 Call_post_5_5_3_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_3_s1, Call_post_5_5_3_s1, L0_5_5_3_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_5_5_9_s1 : ∀ i : L0_5_5_9_s1.Input, L0_5_5_9_s1.Spec.pre i → Call_pre_5_5_9_s1 i := by
  intros
  first
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_9_s1 Call_post_5_5_9_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_5_5_9_s1 : ∀ (i : L0_5_5_9_s1.Input) (o : L0_5_5_9_s1.Output), L0_5_5_9_s1.Spec.pre i → Call_post_5_5_9_s1 i o → L0_5_5_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_5_9_s1 Call_post_5_5_9_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_5_9_s1, Call_post_5_5_9_s1, L0_5_5_9_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_5_6_4i_s1 : ∀ i : L0_5_6_4i_s1.Input, L0_5_6_4i_s1.Spec.pre i → Call_pre_5_6_4i_s1 i := by
  intros
  first
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_6_4i_s1 Call_post_5_6_4i_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_post_Call_5_6_4i_s1 : ∀ (i : L0_5_6_4i_s1.Input) (o : L0_5_6_4i_s1.Output), L0_5_6_4i_s1.Spec.pre i → Call_post_5_6_4i_s1 i o → L0_5_6_4i_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; done)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; omega)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; decide)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1]; grind)
  | (unfold Call_pre_5_6_4i_s1 Call_post_5_6_4i_s1 at *; simp_all; done)
  | (simp_all [Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1, L0_5_6_4i_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_8_3_2_s1, Call_post_8_3_2_s1])

theorem trace_pre_Call_8_3_2_s1 : ∀ i : L0_8_3_2_s1.Input, L0_8_3_2_s1.Spec.pre i → Call_pre_8_3_2_s1 i := by
  intros
  first
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; done)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; omega)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; decide)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; grind)
  | (unfold Call_pre_8_3_2_s1 Call_post_8_3_2_s1 at *; simp_all; done)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1])

theorem trace_post_Call_8_3_2_s1 : ∀ (i : L0_8_3_2_s1.Input) (o : L0_8_3_2_s1.Output), L0_8_3_2_s1.Spec.pre i → Call_post_8_3_2_s1 i o → L0_8_3_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; done)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; omega)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; decide)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1]; grind)
  | (unfold Call_pre_8_3_2_s1 Call_post_8_3_2_s1 at *; simp_all; done)
  | (simp_all [Call_pre_8_3_2_s1, Call_post_8_3_2_s1, L0_8_3_2_s1.Spec, Call_pre_11_5_3_s1, Call_post_11_5_3_s1, Call_pre_11_5_4_s1, Call_post_11_5_4_s1, Call_pre_13_5_3_s1, Call_post_13_5_3_s1, Call_pre_14_4_3_s1, Call_post_14_4_3_s1, Call_pre_4_5_21_s1, Call_post_4_5_21_s1, Call_pre_5_5_12_s1, Call_post_5_5_12_s1, Call_pre_5_5_20_i1, Call_post_5_5_20_i1, Call_pre_5_5_3_s1, Call_post_5_5_3_s1, Call_pre_5_5_9_s1, Call_post_5_5_9_s1, Call_pre_5_6_4i_s1, Call_post_5_6_4i_s1])

-- ===== component Confirm =====

def Confirm_pre_13_5_10i_s1 (i : L0_13_5_10i_s1.Input) : Prop := i.format = "A" ∨ i.format = "B"
def Confirm_post_13_5_10i_s1 (i : L0_13_5_10i_s1.Input) (o : L0_13_5_10i_s1.Output) : Prop := o.decoded = if i.format = "A" then "Decoded format A" else "Decoded format B"

def Confirm_pre_13_5_2_s2 (i : L0_13_5_2_s2.Input) : Prop := i.priority = 1
def Confirm_post_13_5_2_s2 (i : L0_13_5_2_s2.Input) (o : L0_13_5_2_s2.Output) : Prop := o.confirmed = true ∧ (o.confirmed = i.confirmed → i.priority = 1)

def Confirm_pre_13_5_5_s1 (i : L0_13_5_5_s1.Input) : Prop := i.priority = 4
def Confirm_post_13_5_5_s1 (i : L0_13_5_5_s1.Input) (o : L0_13_5_5_s1.Output) : Prop := o.confirmed = true

def Confirm_pre_13_5_7_s1 (i : L0_13_5_7_s1.Input) : Prop := i.shortCode.length = 4 ∧ i.shortCode.toList.all Char.isDigit = true
def Confirm_post_13_5_7_s1 (i : L0_13_5_7_s1.Input) (o : L0_13_5_7_s1.Output) : Prop := 
  (o.confirmed = true ↔ i.shortCode = "1122") ∧
  (o.confirmed = false → o.message = "Invalid short code")

def Confirm_pre_13_5_9_s1 (i : L0_13_5_9_s1.Input) : Prop := i.message ≠ ""
def Confirm_post_13_5_9_s1 (i : L0_13_5_9_s1.Input) (o : L0_13_5_9_s1.Output) : Prop := o.confirmed = true ↔
  (i.message = "M" ∨
   i.message = "m" ∨
   i.message = "Emergency call confirmed" ∨
   i.message = "Emergency call confirmed in progress")

def Confirm_pre_5_4_8_s1 (i : L0_5_4_8_s1.Input) : Prop := i.deregistered = true
def Confirm_post_5_4_8_s1 (i : L0_5_4_8_s1.Input) (o : L0_5_4_8_s1.Output) : Prop := o.sent = true ∧ o.message = "USSD deregistration message"

/-- Component Confirm: owns 13.5.10i/S1, 13.5.2/S2, 13.5.5/S1, 13.5.7/S1, 13.5.9/S1, 5.4.8/S1. -/
def ConfirmContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => Confirm_pre_13_5_10i_s1 i
    | .req_13_5_2_s2 i => Confirm_pre_13_5_2_s2 i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => Confirm_pre_13_5_5_s1 i
    | .req_13_5_7_s1 i => Confirm_pre_13_5_7_s1 i
    | .req_13_5_9_s1 i => Confirm_pre_13_5_9_s1 i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => L0_5_3_12_s1.Spec.pre i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => Confirm_pre_5_4_8_s1 i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => L0_5_5_11_s1.Spec.pre i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_13_5_10i_s1 i => ∃ o, m' = .res_13_5_10i_s1 o ∧ Confirm_post_13_5_10i_s1 i o
    | .req_13_5_2_s2 i => ∃ o, m' = .res_13_5_2_s2 o ∧ Confirm_post_13_5_2_s2 i o
    | .req_13_5_5_s1 i => ∃ o, m' = .res_13_5_5_s1 o ∧ Confirm_post_13_5_5_s1 i o
    | .req_13_5_7_s1 i => ∃ o, m' = .res_13_5_7_s1 o ∧ Confirm_post_13_5_7_s1 i o
    | .req_13_5_9_s1 i => ∃ o, m' = .res_13_5_9_s1 o ∧ Confirm_post_13_5_9_s1 i o
    | .req_5_4_8_s1 i => ∃ o, m' = .res_5_4_8_s1 o ∧ Confirm_post_5_4_8_s1 i o
    | _ => m' = m

theorem trace_pre_Confirm_13_5_10i_s1 : ∀ i : L0_13_5_10i_s1.Input, L0_13_5_10i_s1.Spec.pre i → Confirm_pre_13_5_10i_s1 i := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_10i_s1 Confirm_post_13_5_10i_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_post_Confirm_13_5_10i_s1 : ∀ (i : L0_13_5_10i_s1.Input) (o : L0_13_5_10i_s1.Output), L0_13_5_10i_s1.Spec.pre i → Confirm_post_13_5_10i_s1 i o → L0_13_5_10i_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_10i_s1 Confirm_post_13_5_10i_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, L0_13_5_10i_s1.Spec, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_pre_Confirm_13_5_2_s2 : ∀ i : L0_13_5_2_s2.Input, L0_13_5_2_s2.Spec.pre i → Confirm_pre_13_5_2_s2 i := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_2_s2 Confirm_post_13_5_2_s2 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_post_Confirm_13_5_2_s2 : ∀ (i : L0_13_5_2_s2.Input) (o : L0_13_5_2_s2.Output), L0_13_5_2_s2.Spec.pre i → Confirm_post_13_5_2_s2 i o → L0_13_5_2_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_2_s2 Confirm_post_13_5_2_s2 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, L0_13_5_2_s2.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_pre_Confirm_13_5_5_s1 : ∀ i : L0_13_5_5_s1.Input, L0_13_5_5_s1.Spec.pre i → Confirm_pre_13_5_5_s1 i := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_5_s1 Confirm_post_13_5_5_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_post_Confirm_13_5_5_s1 : ∀ (i : L0_13_5_5_s1.Input) (o : L0_13_5_5_s1.Output), L0_13_5_5_s1.Spec.pre i → Confirm_post_13_5_5_s1 i o → L0_13_5_5_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_5_s1 Confirm_post_13_5_5_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, L0_13_5_5_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_pre_Confirm_13_5_7_s1 : ∀ i : L0_13_5_7_s1.Input, L0_13_5_7_s1.Spec.pre i → Confirm_pre_13_5_7_s1 i := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_7_s1 Confirm_post_13_5_7_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_post_Confirm_13_5_7_s1 : ∀ (i : L0_13_5_7_s1.Input) (o : L0_13_5_7_s1.Output), L0_13_5_7_s1.Spec.pre i → Confirm_post_13_5_7_s1 i o → L0_13_5_7_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_7_s1 Confirm_post_13_5_7_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, L0_13_5_7_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_pre_Confirm_13_5_9_s1 : ∀ i : L0_13_5_9_s1.Input, L0_13_5_9_s1.Spec.pre i → Confirm_pre_13_5_9_s1 i := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_9_s1 Confirm_post_13_5_9_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_post_Confirm_13_5_9_s1 : ∀ (i : L0_13_5_9_s1.Input) (o : L0_13_5_9_s1.Output), L0_13_5_9_s1.Spec.pre i → Confirm_post_13_5_9_s1 i o → L0_13_5_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; done)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; omega)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; decide)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1]; grind)
  | (unfold Confirm_pre_13_5_9_s1 Confirm_post_13_5_9_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1, L0_13_5_9_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1])

theorem trace_pre_Confirm_5_4_8_s1 : ∀ i : L0_5_4_8_s1.Input, L0_5_4_8_s1.Spec.pre i → Confirm_pre_5_4_8_s1 i := by
  intros
  first
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; done)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; omega)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; decide)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; grind)
  | (unfold Confirm_pre_5_4_8_s1 Confirm_post_5_4_8_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1])

theorem trace_post_Confirm_5_4_8_s1 : ∀ (i : L0_5_4_8_s1.Input) (o : L0_5_4_8_s1.Output), L0_5_4_8_s1.Spec.pre i → Confirm_post_5_4_8_s1 i o → L0_5_4_8_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; done)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; omega)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; decide)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1]; grind)
  | (unfold Confirm_pre_5_4_8_s1 Confirm_post_5_4_8_s1 at *; simp_all; done)
  | (simp_all [Confirm_pre_5_4_8_s1, Confirm_post_5_4_8_s1, L0_5_4_8_s1.Spec, Confirm_pre_13_5_10i_s1, Confirm_post_13_5_10i_s1, Confirm_pre_13_5_2_s2, Confirm_post_13_5_2_s2, Confirm_pre_13_5_5_s1, Confirm_post_13_5_5_s1, Confirm_pre_13_5_7_s1, Confirm_post_13_5_7_s1, Confirm_pre_13_5_9_s1, Confirm_post_13_5_9_s1])

-- ===== component Store =====

def Store_pre_5_3_12_s1 (i : L0_5_3_12_s1.Input) : Prop := i.messages.length ≤ 1 ∧ i.messages.any (fun m => m.length ≤ 160)
def Store_post_5_3_12_s1 (i : L0_5_3_12_s1.Input) (o : L0_5_3_12_s1.Output) : Prop := o.displayed = i.messages.head?.getD "" ∧ o.stored = i.messages.head?.getD "" ∧ o.displayed = o.stored

def Store_pre_5_5_11_s1 (i : L0_5_5_11_s1.Input) : Prop := i.storedNumbers ≠ []
def Store_post_5_5_11_s1 (i : L0_5_5_11_s1.Input) (o : L0_5_5_11_s1.Output) : Prop := 
  o.callInitiated = true ↔ 
  ∃ s ∈ i.storedNumbers, s = "M" ∧ 
  (o.callType = "M" ↔ s = "M") ∧ 
  (o.callInitiated = false → o.callType = "")

/-- Component Store: owns 5.3.12/S1, 5.5.11/S1. -/
def StoreContract : Contract CallSysMsg CallSysMsg where
  pre := fun m => match m with
    | .req_10_5_1_s1 i => L0_10_5_1_s1.Spec.pre i
    | .req_11_3_12_s1 i => L0_11_3_12_s1.Spec.pre i
    | .req_11_3_15_s1 i => L0_11_3_15_s1.Spec.pre i
    | .req_11_3_8_s1 i => L0_11_3_8_s1.Spec.pre i
    | .req_11_3_9_s1 i => L0_11_3_9_s1.Spec.pre i
    | .req_11_5_3_s1 i => L0_11_5_3_s1.Spec.pre i
    | .req_11_5_4_s1 i => L0_11_5_4_s1.Spec.pre i
    | .req_13_5_10i_s1 i => L0_13_5_10i_s1.Spec.pre i
    | .req_13_5_2_s2 i => L0_13_5_2_s2.Spec.pre i
    | .req_13_5_3_s1 i => L0_13_5_3_s1.Spec.pre i
    | .req_13_5_5_s1 i => L0_13_5_5_s1.Spec.pre i
    | .req_13_5_7_s1 i => L0_13_5_7_s1.Spec.pre i
    | .req_13_5_9_s1 i => L0_13_5_9_s1.Spec.pre i
    | .req_14_4_3_s1 i => L0_14_4_3_s1.Spec.pre i
    | .req_14_6_1_s1 i => L0_14_6_1_s1.Spec.pre i
    | .req_3_3_4_s1 i => L0_3_3_4_s1.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_7_2_s1 i => L0_3_7_2_s1.Spec.pre i
    | .req_3_7_3_s1 i => L0_3_7_3_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | .req_4_5_21_s1 i => L0_4_5_21_s1.Spec.pre i
    | .req_5_3_12_s1 i => Store_pre_5_3_12_s1 i
    | .req_5_3_9_s2 i => L0_5_3_9_s2.Spec.pre i
    | .req_5_4_11_s1 i => L0_5_4_11_s1.Spec.pre i
    | .req_5_4_2_s1 i => L0_5_4_2_s1.Spec.pre i
    | .req_5_4_8_s1 i => L0_5_4_8_s1.Spec.pre i
    | .req_5_4_9_s1 i => L0_5_4_9_s1.Spec.pre i
    | .req_5_5_11_s1 i => Store_pre_5_5_11_s1 i
    | .req_5_5_12_s1 i => L0_5_5_12_s1.Spec.pre i
    | .req_5_5_20_i1 i => L0_5_5_20_i1.Spec.pre i
    | .req_5_5_3_s1 i => L0_5_5_3_s1.Spec.pre i
    | .req_5_5_9_s1 i => L0_5_5_9_s1.Spec.pre i
    | .req_5_6_3_s1 i => L0_5_6_3_s1.Spec.pre i
    | .req_5_6_4i_s1 i => L0_5_6_4i_s1.Spec.pre i
    | .req_5_6_5_s1 i => L0_5_6_5_s1.Spec.pre i
    | .req_5_7_14_s1 i => L0_5_7_14_s1.Spec.pre i
    | .req_5_7_9_s1 i => L0_5_7_9_s1.Spec.pre i
    | .req_7_3_3_s1 i => L0_7_3_3_s1.Spec.pre i
    | .req_8_2_2_s1 i => L0_8_2_2_s1.Spec.pre i
    | .req_8_2_3_s1 i => L0_8_2_3_s1.Spec.pre i
    | .req_8_3_2_s1 i => L0_8_3_2_s1.Spec.pre i
    | .req_8_3_3_s1 i => L0_8_3_3_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_5_3_12_s1 i => ∃ o, m' = .res_5_3_12_s1 o ∧ Store_post_5_3_12_s1 i o
    | .req_5_5_11_s1 i => ∃ o, m' = .res_5_5_11_s1 o ∧ Store_post_5_5_11_s1 i o
    | _ => m' = m

theorem trace_pre_Store_5_3_12_s1 : ∀ i : L0_5_3_12_s1.Input, L0_5_3_12_s1.Spec.pre i → Store_pre_5_3_12_s1 i := by
  intros
  first
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; done)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; omega)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; decide)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; grind)
  | (unfold Store_pre_5_3_12_s1 Store_post_5_3_12_s1 at *; simp_all; done)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1])

theorem trace_post_Store_5_3_12_s1 : ∀ (i : L0_5_3_12_s1.Input) (o : L0_5_3_12_s1.Output), L0_5_3_12_s1.Spec.pre i → Store_post_5_3_12_s1 i o → L0_5_3_12_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; done)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; omega)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; decide)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1]; grind)
  | (unfold Store_pre_5_3_12_s1 Store_post_5_3_12_s1 at *; simp_all; done)
  | (simp_all [Store_pre_5_3_12_s1, Store_post_5_3_12_s1, L0_5_3_12_s1.Spec, Store_pre_5_5_11_s1, Store_post_5_5_11_s1])

theorem trace_pre_Store_5_5_11_s1 : ∀ i : L0_5_5_11_s1.Input, L0_5_5_11_s1.Spec.pre i → Store_pre_5_5_11_s1 i := by
  intros
  first
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; done)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; omega)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; decide)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; grind)
  | (unfold Store_pre_5_5_11_s1 Store_post_5_5_11_s1 at *; simp_all; done)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1])

theorem trace_post_Store_5_5_11_s1 : ∀ (i : L0_5_5_11_s1.Input) (o : L0_5_5_11_s1.Output), L0_5_5_11_s1.Spec.pre i → Store_post_5_5_11_s1 i o → L0_5_5_11_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; done)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; omega)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; decide)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1]; grind)
  | (unfold Store_pre_5_5_11_s1 Store_post_5_5_11_s1 at *; simp_all; done)
  | (simp_all [Store_pre_5_5_11_s1, Store_post_5_5_11_s1, L0_5_5_11_s1.Spec, Store_pre_5_3_12_s1, Store_post_5_3_12_s1])

theorem po1_ElapseMicro_DtmfSequence : Contract.Compatible ElapseMicroContract DtmfSequenceContract := by
  intro m m' hpre hpost
  cases m with
  | req_10_5_1_s1 i => cases hpost; exact hpre
  | res_10_5_1_s1 o => cases hpost; exact trivial
  | req_11_3_12_s1 i => cases hpost; exact hpre
  | res_11_3_12_s1 o => cases hpost; exact trivial
  | req_11_3_15_s1 i => cases hpost; exact hpre
  | res_11_3_15_s1 o => cases hpost; exact trivial
  | req_11_3_8_s1 i => cases hpost; exact hpre
  | res_11_3_8_s1 o => cases hpost; exact trivial
  | req_11_3_9_s1 i => cases hpost; exact hpre
  | res_11_3_9_s1 o => cases hpost; exact trivial
  | req_11_5_3_s1 i => cases hpost; exact hpre
  | res_11_5_3_s1 o => cases hpost; exact trivial
  | req_11_5_4_s1 i => cases hpost; exact hpre
  | res_11_5_4_s1 o => cases hpost; exact trivial
  | req_13_5_10i_s1 i => cases hpost; exact hpre
  | res_13_5_10i_s1 o => cases hpost; exact trivial
  | req_13_5_2_s2 i => cases hpost; exact hpre
  | res_13_5_2_s2 o => cases hpost; exact trivial
  | req_13_5_3_s1 i => cases hpost; exact hpre
  | res_13_5_3_s1 o => cases hpost; exact trivial
  | req_13_5_5_s1 i => cases hpost; exact hpre
  | res_13_5_5_s1 o => cases hpost; exact trivial
  | req_13_5_7_s1 i => cases hpost; exact hpre
  | res_13_5_7_s1 o => cases hpost; exact trivial
  | req_13_5_9_s1 i => cases hpost; exact hpre
  | res_13_5_9_s1 o => cases hpost; exact trivial
  | req_14_4_3_s1 i => cases hpost; exact hpre
  | res_14_4_3_s1 o => cases hpost; exact trivial
  | req_14_6_1_s1 i => cases hpost; exact hpre
  | res_14_6_1_s1 o => cases hpost; exact trivial
  | req_3_3_4_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_4_s1 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_7_2_s1 i => cases hpost; exact trace_pre_DtmfSequence_3_7_2_s1 i hpre
  | res_3_7_2_s1 o => cases hpost; exact trivial
  | req_3_7_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_7_3_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact trace_pre_DtmfSequence_3_8_4_s1 i hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial
  | req_4_5_21_s1 i => cases hpost; exact hpre
  | res_4_5_21_s1 o => cases hpost; exact trivial
  | req_5_3_12_s1 i => cases hpost; exact hpre
  | res_5_3_12_s1 o => cases hpost; exact trivial
  | req_5_3_9_s2 i => cases hpost; exact hpre
  | res_5_3_9_s2 o => cases hpost; exact trivial
  | req_5_4_11_s1 i => cases hpost; exact hpre
  | res_5_4_11_s1 o => cases hpost; exact trivial
  | req_5_4_2_s1 i => cases hpost; exact hpre
  | res_5_4_2_s1 o => cases hpost; exact trivial
  | req_5_4_8_s1 i => cases hpost; exact hpre
  | res_5_4_8_s1 o => cases hpost; exact trivial
  | req_5_4_9_s1 i => cases hpost; exact hpre
  | res_5_4_9_s1 o => cases hpost; exact trivial
  | req_5_5_11_s1 i => cases hpost; exact hpre
  | res_5_5_11_s1 o => cases hpost; exact trivial
  | req_5_5_12_s1 i => cases hpost; exact hpre
  | res_5_5_12_s1 o => cases hpost; exact trivial
  | req_5_5_20_i1 i => cases hpost; exact hpre
  | res_5_5_20_i1 o => cases hpost; exact trivial
  | req_5_5_3_s1 i => cases hpost; exact hpre
  | res_5_5_3_s1 o => cases hpost; exact trivial
  | req_5_5_9_s1 i => cases hpost; exact hpre
  | res_5_5_9_s1 o => cases hpost; exact trivial
  | req_5_6_3_s1 i => cases hpost; exact hpre
  | res_5_6_3_s1 o => cases hpost; exact trivial
  | req_5_6_4i_s1 i => cases hpost; exact hpre
  | res_5_6_4i_s1 o => cases hpost; exact trivial
  | req_5_6_5_s1 i => cases hpost; exact hpre
  | res_5_6_5_s1 o => cases hpost; exact trivial
  | req_5_7_14_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_7_14_s1 o => cases hpost; exact trivial
  | req_5_7_9_s1 i => cases hpost; exact hpre
  | res_5_7_9_s1 o => cases hpost; exact trivial
  | req_7_3_3_s1 i => cases hpost; exact hpre
  | res_7_3_3_s1 o => cases hpost; exact trivial
  | req_8_2_2_s1 i => cases hpost; exact trace_pre_DtmfSequence_8_2_2_s1 i hpre
  | res_8_2_2_s1 o => cases hpost; exact trivial
  | req_8_2_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_8_2_3_s1 o => cases hpost; exact trivial
  | req_8_3_2_s1 i => cases hpost; exact hpre
  | res_8_3_2_s1 o => cases hpost; exact trivial
  | req_8_3_3_s1 i => cases hpost; exact trace_pre_DtmfSequence_8_3_3_s1 i hpre
  | res_8_3_3_s1 o => cases hpost; exact trivial

theorem po1_DtmfSequence_Mobile : Contract.Compatible DtmfSequenceContract MobileContract := by
  intro m m' hpre hpost
  cases m with
  | req_10_5_1_s1 i => cases hpost; exact hpre
  | res_10_5_1_s1 o => cases hpost; exact trivial
  | req_11_3_12_s1 i => cases hpost; exact trace_pre_Mobile_11_3_12_s1 i hpre
  | res_11_3_12_s1 o => cases hpost; exact trivial
  | req_11_3_15_s1 i => cases hpost; exact hpre
  | res_11_3_15_s1 o => cases hpost; exact trivial
  | req_11_3_8_s1 i => cases hpost; exact trace_pre_Mobile_11_3_8_s1 i hpre
  | res_11_3_8_s1 o => cases hpost; exact trivial
  | req_11_3_9_s1 i => cases hpost; exact trace_pre_Mobile_11_3_9_s1 i hpre
  | res_11_3_9_s1 o => cases hpost; exact trivial
  | req_11_5_3_s1 i => cases hpost; exact hpre
  | res_11_5_3_s1 o => cases hpost; exact trivial
  | req_11_5_4_s1 i => cases hpost; exact hpre
  | res_11_5_4_s1 o => cases hpost; exact trivial
  | req_13_5_10i_s1 i => cases hpost; exact hpre
  | res_13_5_10i_s1 o => cases hpost; exact trivial
  | req_13_5_2_s2 i => cases hpost; exact hpre
  | res_13_5_2_s2 o => cases hpost; exact trivial
  | req_13_5_3_s1 i => cases hpost; exact hpre
  | res_13_5_3_s1 o => cases hpost; exact trivial
  | req_13_5_5_s1 i => cases hpost; exact hpre
  | res_13_5_5_s1 o => cases hpost; exact trivial
  | req_13_5_7_s1 i => cases hpost; exact hpre
  | res_13_5_7_s1 o => cases hpost; exact trivial
  | req_13_5_9_s1 i => cases hpost; exact hpre
  | res_13_5_9_s1 o => cases hpost; exact trivial
  | req_14_4_3_s1 i => cases hpost; exact hpre
  | res_14_4_3_s1 o => cases hpost; exact trivial
  | req_14_6_1_s1 i => cases hpost; exact hpre
  | res_14_6_1_s1 o => cases hpost; exact trivial
  | req_3_3_4_s1 i => cases hpost; exact hpre
  | res_3_3_4_s1 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_7_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_7_2_s1 o => cases hpost; exact trivial
  | req_3_7_3_s1 i => cases hpost; exact hpre
  | res_3_7_3_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_8_4_s1 o => cases hpost; exact trivial
  | req_4_5_21_s1 i => cases hpost; exact hpre
  | res_4_5_21_s1 o => cases hpost; exact trivial
  | req_5_3_12_s1 i => cases hpost; exact hpre
  | res_5_3_12_s1 o => cases hpost; exact trivial
  | req_5_3_9_s2 i => cases hpost; exact hpre
  | res_5_3_9_s2 o => cases hpost; exact trivial
  | req_5_4_11_s1 i => cases hpost; exact hpre
  | res_5_4_11_s1 o => cases hpost; exact trivial
  | req_5_4_2_s1 i => cases hpost; exact hpre
  | res_5_4_2_s1 o => cases hpost; exact trivial
  | req_5_4_8_s1 i => cases hpost; exact hpre
  | res_5_4_8_s1 o => cases hpost; exact trivial
  | req_5_4_9_s1 i => cases hpost; exact hpre
  | res_5_4_9_s1 o => cases hpost; exact trivial
  | req_5_5_11_s1 i => cases hpost; exact hpre
  | res_5_5_11_s1 o => cases hpost; exact trivial
  | req_5_5_12_s1 i => cases hpost; exact hpre
  | res_5_5_12_s1 o => cases hpost; exact trivial
  | req_5_5_20_i1 i => cases hpost; exact hpre
  | res_5_5_20_i1 o => cases hpost; exact trivial
  | req_5_5_3_s1 i => cases hpost; exact hpre
  | res_5_5_3_s1 o => cases hpost; exact trivial
  | req_5_5_9_s1 i => cases hpost; exact hpre
  | res_5_5_9_s1 o => cases hpost; exact trivial
  | req_5_6_3_s1 i => cases hpost; exact hpre
  | res_5_6_3_s1 o => cases hpost; exact trivial
  | req_5_6_4i_s1 i => cases hpost; exact hpre
  | res_5_6_4i_s1 o => cases hpost; exact trivial
  | req_5_6_5_s1 i => cases hpost; exact hpre
  | res_5_6_5_s1 o => cases hpost; exact trivial
  | req_5_7_14_s1 i => cases hpost; exact hpre
  | res_5_7_14_s1 o => cases hpost; exact trivial
  | req_5_7_9_s1 i => cases hpost; exact hpre
  | res_5_7_9_s1 o => cases hpost; exact trivial
  | req_7_3_3_s1 i => cases hpost; exact hpre
  | res_7_3_3_s1 o => cases hpost; exact trivial
  | req_8_2_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_8_2_2_s1 o => cases hpost; exact trivial
  | req_8_2_3_s1 i => cases hpost; exact hpre
  | res_8_2_3_s1 o => cases hpost; exact trivial
  | req_8_3_2_s1 i => cases hpost; exact hpre
  | res_8_3_2_s1 o => cases hpost; exact trivial
  | req_8_3_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_8_3_3_s1 o => cases hpost; exact trivial

theorem po1_Mobile_Network : Contract.Compatible MobileContract NetworkContract := by
  intro m m' hpre hpost
  cases m with
  | req_10_5_1_s1 i => cases hpost; exact trace_pre_Network_10_5_1_s1 i hpre
  | res_10_5_1_s1 o => cases hpost; exact trivial
  | req_11_3_12_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_11_3_12_s1 o => cases hpost; exact trivial
  | req_11_3_15_s1 i => cases hpost; exact hpre
  | res_11_3_15_s1 o => cases hpost; exact trivial
  | req_11_3_8_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_11_3_8_s1 o => cases hpost; exact trivial
  | req_11_3_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_11_3_9_s1 o => cases hpost; exact trivial
  | req_11_5_3_s1 i => cases hpost; exact hpre
  | res_11_5_3_s1 o => cases hpost; exact trivial
  | req_11_5_4_s1 i => cases hpost; exact hpre
  | res_11_5_4_s1 o => cases hpost; exact trivial
  | req_13_5_10i_s1 i => cases hpost; exact hpre
  | res_13_5_10i_s1 o => cases hpost; exact trivial
  | req_13_5_2_s2 i => cases hpost; exact hpre
  | res_13_5_2_s2 o => cases hpost; exact trivial
  | req_13_5_3_s1 i => cases hpost; exact hpre
  | res_13_5_3_s1 o => cases hpost; exact trivial
  | req_13_5_5_s1 i => cases hpost; exact hpre
  | res_13_5_5_s1 o => cases hpost; exact trivial
  | req_13_5_7_s1 i => cases hpost; exact hpre
  | res_13_5_7_s1 o => cases hpost; exact trivial
  | req_13_5_9_s1 i => cases hpost; exact hpre
  | res_13_5_9_s1 o => cases hpost; exact trivial
  | req_14_4_3_s1 i => cases hpost; exact hpre
  | res_14_4_3_s1 o => cases hpost; exact trivial
  | req_14_6_1_s1 i => cases hpost; exact hpre
  | res_14_6_1_s1 o => cases hpost; exact trivial
  | req_3_3_4_s1 i => cases hpost; exact hpre
  | res_3_3_4_s1 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_7_2_s1 i => cases hpost; exact hpre
  | res_3_7_2_s1 o => cases hpost; exact trivial
  | req_3_7_3_s1 i => cases hpost; exact hpre
  | res_3_7_3_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial
  | req_4_5_21_s1 i => cases hpost; exact hpre
  | res_4_5_21_s1 o => cases hpost; exact trivial
  | req_5_3_12_s1 i => cases hpost; exact hpre
  | res_5_3_12_s1 o => cases hpost; exact trivial
  | req_5_3_9_s2 i => cases hpost; exact hpre
  | res_5_3_9_s2 o => cases hpost; exact trivial
  | req_5_4_11_s1 i => cases hpost; exact hpre
  | res_5_4_11_s1 o => cases hpost; exact trivial
  | req_5_4_2_s1 i => cases hpost; exact trace_pre_Network_5_4_2_s1 i hpre
  | res_5_4_2_s1 o => cases hpost; exact trivial
  | req_5_4_8_s1 i => cases hpost; exact hpre
  | res_5_4_8_s1 o => cases hpost; exact trivial
  | req_5_4_9_s1 i => cases hpost; exact hpre
  | res_5_4_9_s1 o => cases hpost; exact trivial
  | req_5_5_11_s1 i => cases hpost; exact hpre
  | res_5_5_11_s1 o => cases hpost; exact trivial
  | req_5_5_12_s1 i => cases hpost; exact hpre
  | res_5_5_12_s1 o => cases hpost; exact trivial
  | req_5_5_20_i1 i => cases hpost; exact hpre
  | res_5_5_20_i1 o => cases hpost; exact trivial
  | req_5_5_3_s1 i => cases hpost; exact hpre
  | res_5_5_3_s1 o => cases hpost; exact trivial
  | req_5_5_9_s1 i => cases hpost; exact hpre
  | res_5_5_9_s1 o => cases hpost; exact trivial
  | req_5_6_3_s1 i => cases hpost; exact trace_pre_Network_5_6_3_s1 i hpre
  | res_5_6_3_s1 o => cases hpost; exact trivial
  | req_5_6_4i_s1 i => cases hpost; exact hpre
  | res_5_6_4i_s1 o => cases hpost; exact trivial
  | req_5_6_5_s1 i => cases hpost; exact trace_pre_Network_5_6_5_s1 i hpre
  | res_5_6_5_s1 o => cases hpost; exact trivial
  | req_5_7_14_s1 i => cases hpost; exact hpre
  | res_5_7_14_s1 o => cases hpost; exact trivial
  | req_5_7_9_s1 i => cases hpost; exact trace_pre_Network_5_7_9_s1 i hpre
  | res_5_7_9_s1 o => cases hpost; exact trivial
  | req_7_3_3_s1 i => cases hpost; exact hpre
  | res_7_3_3_s1 o => cases hpost; exact trivial
  | req_8_2_2_s1 i => cases hpost; exact hpre
  | res_8_2_2_s1 o => cases hpost; exact trivial
  | req_8_2_3_s1 i => cases hpost; exact hpre
  | res_8_2_3_s1 o => cases hpost; exact trivial
  | req_8_3_2_s1 i => cases hpost; exact hpre
  | res_8_3_2_s1 o => cases hpost; exact trivial
  | req_8_3_3_s1 i => cases hpost; exact hpre
  | res_8_3_3_s1 o => cases hpost; exact trivial

theorem po1_Network_Functional : Contract.Compatible NetworkContract FunctionalContract := by
  intro m m' hpre hpost
  cases m with
  | req_10_5_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_10_5_1_s1 o => cases hpost; exact trivial
  | req_11_3_12_s1 i => cases hpost; exact hpre
  | res_11_3_12_s1 o => cases hpost; exact trivial
  | req_11_3_15_s1 i => cases hpost; exact trace_pre_Functional_11_3_15_s1 i hpre
  | res_11_3_15_s1 o => cases hpost; exact trivial
  | req_11_3_8_s1 i => cases hpost; exact hpre
  | res_11_3_8_s1 o => cases hpost; exact trivial
  | req_11_3_9_s1 i => cases hpost; exact hpre
  | res_11_3_9_s1 o => cases hpost; exact trivial
  | req_11_5_3_s1 i => cases hpost; exact hpre
  | res_11_5_3_s1 o => cases hpost; exact trivial
  | req_11_5_4_s1 i => cases hpost; exact hpre
  | res_11_5_4_s1 o => cases hpost; exact trivial
  | req_13_5_10i_s1 i => cases hpost; exact hpre
  | res_13_5_10i_s1 o => cases hpost; exact trivial
  | req_13_5_2_s2 i => cases hpost; exact hpre
  | res_13_5_2_s2 o => cases hpost; exact trivial
  | req_13_5_3_s1 i => cases hpost; exact hpre
  | res_13_5_3_s1 o => cases hpost; exact trivial
  | req_13_5_5_s1 i => cases hpost; exact hpre
  | res_13_5_5_s1 o => cases hpost; exact trivial
  | req_13_5_7_s1 i => cases hpost; exact hpre
  | res_13_5_7_s1 o => cases hpost; exact trivial
  | req_13_5_9_s1 i => cases hpost; exact hpre
  | res_13_5_9_s1 o => cases hpost; exact trivial
  | req_14_4_3_s1 i => cases hpost; exact hpre
  | res_14_4_3_s1 o => cases hpost; exact trivial
  | req_14_6_1_s1 i => cases hpost; exact trace_pre_Functional_14_6_1_s1 i hpre
  | res_14_6_1_s1 o => cases hpost; exact trivial
  | req_3_3_4_s1 i => cases hpost; exact hpre
  | res_3_3_4_s1 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_7_2_s1 i => cases hpost; exact hpre
  | res_3_7_2_s1 o => cases hpost; exact trivial
  | req_3_7_3_s1 i => cases hpost; exact hpre
  | res_3_7_3_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial
  | req_4_5_21_s1 i => cases hpost; exact hpre
  | res_4_5_21_s1 o => cases hpost; exact trivial
  | req_5_3_12_s1 i => cases hpost; exact hpre
  | res_5_3_12_s1 o => cases hpost; exact trivial
  | req_5_3_9_s2 i => cases hpost; exact trace_pre_Functional_5_3_9_s2 i hpre
  | res_5_3_9_s2 o => cases hpost; exact trivial
  | req_5_4_11_s1 i => cases hpost; exact trace_pre_Functional_5_4_11_s1 i hpre
  | res_5_4_11_s1 o => cases hpost; exact trivial
  | req_5_4_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_4_2_s1 o => cases hpost; exact trivial
  | req_5_4_8_s1 i => cases hpost; exact hpre
  | res_5_4_8_s1 o => cases hpost; exact trivial
  | req_5_4_9_s1 i => cases hpost; exact trace_pre_Functional_5_4_9_s1 i hpre
  | res_5_4_9_s1 o => cases hpost; exact trivial
  | req_5_5_11_s1 i => cases hpost; exact hpre
  | res_5_5_11_s1 o => cases hpost; exact trivial
  | req_5_5_12_s1 i => cases hpost; exact hpre
  | res_5_5_12_s1 o => cases hpost; exact trivial
  | req_5_5_20_i1 i => cases hpost; exact hpre
  | res_5_5_20_i1 o => cases hpost; exact trivial
  | req_5_5_3_s1 i => cases hpost; exact hpre
  | res_5_5_3_s1 o => cases hpost; exact trivial
  | req_5_5_9_s1 i => cases hpost; exact hpre
  | res_5_5_9_s1 o => cases hpost; exact trivial
  | req_5_6_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_6_3_s1 o => cases hpost; exact trivial
  | req_5_6_4i_s1 i => cases hpost; exact hpre
  | res_5_6_4i_s1 o => cases hpost; exact trivial
  | req_5_6_5_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_6_5_s1 o => cases hpost; exact trivial
  | req_5_7_14_s1 i => cases hpost; exact hpre
  | res_5_7_14_s1 o => cases hpost; exact trivial
  | req_5_7_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_7_9_s1 o => cases hpost; exact trivial
  | req_7_3_3_s1 i => cases hpost; exact trace_pre_Functional_7_3_3_s1 i hpre
  | res_7_3_3_s1 o => cases hpost; exact trivial
  | req_8_2_2_s1 i => cases hpost; exact hpre
  | res_8_2_2_s1 o => cases hpost; exact trivial
  | req_8_2_3_s1 i => cases hpost; exact hpre
  | res_8_2_3_s1 o => cases hpost; exact trivial
  | req_8_3_2_s1 i => cases hpost; exact hpre
  | res_8_3_2_s1 o => cases hpost; exact trivial
  | req_8_3_3_s1 i => cases hpost; exact hpre
  | res_8_3_3_s1 o => cases hpost; exact trivial

theorem po1_Functional_Call : Contract.Compatible FunctionalContract CallContract := by
  intro m m' hpre hpost
  cases m with
  | req_10_5_1_s1 i => cases hpost; exact hpre
  | res_10_5_1_s1 o => cases hpost; exact trivial
  | req_11_3_12_s1 i => cases hpost; exact hpre
  | res_11_3_12_s1 o => cases hpost; exact trivial
  | req_11_3_15_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_11_3_15_s1 o => cases hpost; exact trivial
  | req_11_3_8_s1 i => cases hpost; exact hpre
  | res_11_3_8_s1 o => cases hpost; exact trivial
  | req_11_3_9_s1 i => cases hpost; exact hpre
  | res_11_3_9_s1 o => cases hpost; exact trivial
  | req_11_5_3_s1 i => cases hpost; exact trace_pre_Call_11_5_3_s1 i hpre
  | res_11_5_3_s1 o => cases hpost; exact trivial
  | req_11_5_4_s1 i => cases hpost; exact trace_pre_Call_11_5_4_s1 i hpre
  | res_11_5_4_s1 o => cases hpost; exact trivial
  | req_13_5_10i_s1 i => cases hpost; exact hpre
  | res_13_5_10i_s1 o => cases hpost; exact trivial
  | req_13_5_2_s2 i => cases hpost; exact hpre
  | res_13_5_2_s2 o => cases hpost; exact trivial
  | req_13_5_3_s1 i => cases hpost; exact trace_pre_Call_13_5_3_s1 i hpre
  | res_13_5_3_s1 o => cases hpost; exact trivial
  | req_13_5_5_s1 i => cases hpost; exact hpre
  | res_13_5_5_s1 o => cases hpost; exact trivial
  | req_13_5_7_s1 i => cases hpost; exact hpre
  | res_13_5_7_s1 o => cases hpost; exact trivial
  | req_13_5_9_s1 i => cases hpost; exact hpre
  | res_13_5_9_s1 o => cases hpost; exact trivial
  | req_14_4_3_s1 i => cases hpost; exact trace_pre_Call_14_4_3_s1 i hpre
  | res_14_4_3_s1 o => cases hpost; exact trivial
  | req_14_6_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_14_6_1_s1 o => cases hpost; exact trivial
  | req_3_3_4_s1 i => cases hpost; exact hpre
  | res_3_3_4_s1 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_7_2_s1 i => cases hpost; exact hpre
  | res_3_7_2_s1 o => cases hpost; exact trivial
  | req_3_7_3_s1 i => cases hpost; exact hpre
  | res_3_7_3_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial
  | req_4_5_21_s1 i => cases hpost; exact trace_pre_Call_4_5_21_s1 i hpre
  | res_4_5_21_s1 o => cases hpost; exact trivial
  | req_5_3_12_s1 i => cases hpost; exact hpre
  | res_5_3_12_s1 o => cases hpost; exact trivial
  | req_5_3_9_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_3_9_s2 o => cases hpost; exact trivial
  | req_5_4_11_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_4_11_s1 o => cases hpost; exact trivial
  | req_5_4_2_s1 i => cases hpost; exact hpre
  | res_5_4_2_s1 o => cases hpost; exact trivial
  | req_5_4_8_s1 i => cases hpost; exact hpre
  | res_5_4_8_s1 o => cases hpost; exact trivial
  | req_5_4_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_4_9_s1 o => cases hpost; exact trivial
  | req_5_5_11_s1 i => cases hpost; exact hpre
  | res_5_5_11_s1 o => cases hpost; exact trivial
  | req_5_5_12_s1 i => cases hpost; exact trace_pre_Call_5_5_12_s1 i hpre
  | res_5_5_12_s1 o => cases hpost; exact trivial
  | req_5_5_20_i1 i => cases hpost; exact trace_pre_Call_5_5_20_i1 i hpre
  | res_5_5_20_i1 o => cases hpost; exact trivial
  | req_5_5_3_s1 i => cases hpost; exact trace_pre_Call_5_5_3_s1 i hpre
  | res_5_5_3_s1 o => cases hpost; exact trivial
  | req_5_5_9_s1 i => cases hpost; exact trace_pre_Call_5_5_9_s1 i hpre
  | res_5_5_9_s1 o => cases hpost; exact trivial
  | req_5_6_3_s1 i => cases hpost; exact hpre
  | res_5_6_3_s1 o => cases hpost; exact trivial
  | req_5_6_4i_s1 i => cases hpost; exact trace_pre_Call_5_6_4i_s1 i hpre
  | res_5_6_4i_s1 o => cases hpost; exact trivial
  | req_5_6_5_s1 i => cases hpost; exact hpre
  | res_5_6_5_s1 o => cases hpost; exact trivial
  | req_5_7_14_s1 i => cases hpost; exact hpre
  | res_5_7_14_s1 o => cases hpost; exact trivial
  | req_5_7_9_s1 i => cases hpost; exact hpre
  | res_5_7_9_s1 o => cases hpost; exact trivial
  | req_7_3_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_7_3_3_s1 o => cases hpost; exact trivial
  | req_8_2_2_s1 i => cases hpost; exact hpre
  | res_8_2_2_s1 o => cases hpost; exact trivial
  | req_8_2_3_s1 i => cases hpost; exact hpre
  | res_8_2_3_s1 o => cases hpost; exact trivial
  | req_8_3_2_s1 i => cases hpost; exact trace_pre_Call_8_3_2_s1 i hpre
  | res_8_3_2_s1 o => cases hpost; exact trivial
  | req_8_3_3_s1 i => cases hpost; exact hpre
  | res_8_3_3_s1 o => cases hpost; exact trivial

theorem po1_Call_Confirm : Contract.Compatible CallContract ConfirmContract := by
  intro m m' hpre hpost
  cases m with
  | req_10_5_1_s1 i => cases hpost; exact hpre
  | res_10_5_1_s1 o => cases hpost; exact trivial
  | req_11_3_12_s1 i => cases hpost; exact hpre
  | res_11_3_12_s1 o => cases hpost; exact trivial
  | req_11_3_15_s1 i => cases hpost; exact hpre
  | res_11_3_15_s1 o => cases hpost; exact trivial
  | req_11_3_8_s1 i => cases hpost; exact hpre
  | res_11_3_8_s1 o => cases hpost; exact trivial
  | req_11_3_9_s1 i => cases hpost; exact hpre
  | res_11_3_9_s1 o => cases hpost; exact trivial
  | req_11_5_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_11_5_3_s1 o => cases hpost; exact trivial
  | req_11_5_4_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_11_5_4_s1 o => cases hpost; exact trivial
  | req_13_5_10i_s1 i => cases hpost; exact trace_pre_Confirm_13_5_10i_s1 i hpre
  | res_13_5_10i_s1 o => cases hpost; exact trivial
  | req_13_5_2_s2 i => cases hpost; exact trace_pre_Confirm_13_5_2_s2 i hpre
  | res_13_5_2_s2 o => cases hpost; exact trivial
  | req_13_5_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_13_5_3_s1 o => cases hpost; exact trivial
  | req_13_5_5_s1 i => cases hpost; exact trace_pre_Confirm_13_5_5_s1 i hpre
  | res_13_5_5_s1 o => cases hpost; exact trivial
  | req_13_5_7_s1 i => cases hpost; exact trace_pre_Confirm_13_5_7_s1 i hpre
  | res_13_5_7_s1 o => cases hpost; exact trivial
  | req_13_5_9_s1 i => cases hpost; exact trace_pre_Confirm_13_5_9_s1 i hpre
  | res_13_5_9_s1 o => cases hpost; exact trivial
  | req_14_4_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_14_4_3_s1 o => cases hpost; exact trivial
  | req_14_6_1_s1 i => cases hpost; exact hpre
  | res_14_6_1_s1 o => cases hpost; exact trivial
  | req_3_3_4_s1 i => cases hpost; exact hpre
  | res_3_3_4_s1 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_7_2_s1 i => cases hpost; exact hpre
  | res_3_7_2_s1 o => cases hpost; exact trivial
  | req_3_7_3_s1 i => cases hpost; exact hpre
  | res_3_7_3_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial
  | req_4_5_21_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_5_21_s1 o => cases hpost; exact trivial
  | req_5_3_12_s1 i => cases hpost; exact hpre
  | res_5_3_12_s1 o => cases hpost; exact trivial
  | req_5_3_9_s2 i => cases hpost; exact hpre
  | res_5_3_9_s2 o => cases hpost; exact trivial
  | req_5_4_11_s1 i => cases hpost; exact hpre
  | res_5_4_11_s1 o => cases hpost; exact trivial
  | req_5_4_2_s1 i => cases hpost; exact hpre
  | res_5_4_2_s1 o => cases hpost; exact trivial
  | req_5_4_8_s1 i => cases hpost; exact trace_pre_Confirm_5_4_8_s1 i hpre
  | res_5_4_8_s1 o => cases hpost; exact trivial
  | req_5_4_9_s1 i => cases hpost; exact hpre
  | res_5_4_9_s1 o => cases hpost; exact trivial
  | req_5_5_11_s1 i => cases hpost; exact hpre
  | res_5_5_11_s1 o => cases hpost; exact trivial
  | req_5_5_12_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_5_12_s1 o => cases hpost; exact trivial
  | req_5_5_20_i1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_5_20_i1 o => cases hpost; exact trivial
  | req_5_5_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_5_3_s1 o => cases hpost; exact trivial
  | req_5_5_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_5_9_s1 o => cases hpost; exact trivial
  | req_5_6_3_s1 i => cases hpost; exact hpre
  | res_5_6_3_s1 o => cases hpost; exact trivial
  | req_5_6_4i_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_6_4i_s1 o => cases hpost; exact trivial
  | req_5_6_5_s1 i => cases hpost; exact hpre
  | res_5_6_5_s1 o => cases hpost; exact trivial
  | req_5_7_14_s1 i => cases hpost; exact hpre
  | res_5_7_14_s1 o => cases hpost; exact trivial
  | req_5_7_9_s1 i => cases hpost; exact hpre
  | res_5_7_9_s1 o => cases hpost; exact trivial
  | req_7_3_3_s1 i => cases hpost; exact hpre
  | res_7_3_3_s1 o => cases hpost; exact trivial
  | req_8_2_2_s1 i => cases hpost; exact hpre
  | res_8_2_2_s1 o => cases hpost; exact trivial
  | req_8_2_3_s1 i => cases hpost; exact hpre
  | res_8_2_3_s1 o => cases hpost; exact trivial
  | req_8_3_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_8_3_2_s1 o => cases hpost; exact trivial
  | req_8_3_3_s1 i => cases hpost; exact hpre
  | res_8_3_3_s1 o => cases hpost; exact trivial

theorem po1_Confirm_Store : Contract.Compatible ConfirmContract StoreContract := by
  intro m m' hpre hpost
  cases m with
  | req_10_5_1_s1 i => cases hpost; exact hpre
  | res_10_5_1_s1 o => cases hpost; exact trivial
  | req_11_3_12_s1 i => cases hpost; exact hpre
  | res_11_3_12_s1 o => cases hpost; exact trivial
  | req_11_3_15_s1 i => cases hpost; exact hpre
  | res_11_3_15_s1 o => cases hpost; exact trivial
  | req_11_3_8_s1 i => cases hpost; exact hpre
  | res_11_3_8_s1 o => cases hpost; exact trivial
  | req_11_3_9_s1 i => cases hpost; exact hpre
  | res_11_3_9_s1 o => cases hpost; exact trivial
  | req_11_5_3_s1 i => cases hpost; exact hpre
  | res_11_5_3_s1 o => cases hpost; exact trivial
  | req_11_5_4_s1 i => cases hpost; exact hpre
  | res_11_5_4_s1 o => cases hpost; exact trivial
  | req_13_5_10i_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_13_5_10i_s1 o => cases hpost; exact trivial
  | req_13_5_2_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_13_5_2_s2 o => cases hpost; exact trivial
  | req_13_5_3_s1 i => cases hpost; exact hpre
  | res_13_5_3_s1 o => cases hpost; exact trivial
  | req_13_5_5_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_13_5_5_s1 o => cases hpost; exact trivial
  | req_13_5_7_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_13_5_7_s1 o => cases hpost; exact trivial
  | req_13_5_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_13_5_9_s1 o => cases hpost; exact trivial
  | req_14_4_3_s1 i => cases hpost; exact hpre
  | res_14_4_3_s1 o => cases hpost; exact trivial
  | req_14_6_1_s1 i => cases hpost; exact hpre
  | res_14_6_1_s1 o => cases hpost; exact trivial
  | req_3_3_4_s1 i => cases hpost; exact hpre
  | res_3_3_4_s1 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_7_2_s1 i => cases hpost; exact hpre
  | res_3_7_2_s1 o => cases hpost; exact trivial
  | req_3_7_3_s1 i => cases hpost; exact hpre
  | res_3_7_3_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial
  | req_4_5_21_s1 i => cases hpost; exact hpre
  | res_4_5_21_s1 o => cases hpost; exact trivial
  | req_5_3_12_s1 i => cases hpost; exact trace_pre_Store_5_3_12_s1 i hpre
  | res_5_3_12_s1 o => cases hpost; exact trivial
  | req_5_3_9_s2 i => cases hpost; exact hpre
  | res_5_3_9_s2 o => cases hpost; exact trivial
  | req_5_4_11_s1 i => cases hpost; exact hpre
  | res_5_4_11_s1 o => cases hpost; exact trivial
  | req_5_4_2_s1 i => cases hpost; exact hpre
  | res_5_4_2_s1 o => cases hpost; exact trivial
  | req_5_4_8_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_4_8_s1 o => cases hpost; exact trivial
  | req_5_4_9_s1 i => cases hpost; exact hpre
  | res_5_4_9_s1 o => cases hpost; exact trivial
  | req_5_5_11_s1 i => cases hpost; exact trace_pre_Store_5_5_11_s1 i hpre
  | res_5_5_11_s1 o => cases hpost; exact trivial
  | req_5_5_12_s1 i => cases hpost; exact hpre
  | res_5_5_12_s1 o => cases hpost; exact trivial
  | req_5_5_20_i1 i => cases hpost; exact hpre
  | res_5_5_20_i1 o => cases hpost; exact trivial
  | req_5_5_3_s1 i => cases hpost; exact hpre
  | res_5_5_3_s1 o => cases hpost; exact trivial
  | req_5_5_9_s1 i => cases hpost; exact hpre
  | res_5_5_9_s1 o => cases hpost; exact trivial
  | req_5_6_3_s1 i => cases hpost; exact hpre
  | res_5_6_3_s1 o => cases hpost; exact trivial
  | req_5_6_4i_s1 i => cases hpost; exact hpre
  | res_5_6_4i_s1 o => cases hpost; exact trivial
  | req_5_6_5_s1 i => cases hpost; exact hpre
  | res_5_6_5_s1 o => cases hpost; exact trivial
  | req_5_7_14_s1 i => cases hpost; exact hpre
  | res_5_7_14_s1 o => cases hpost; exact trivial
  | req_5_7_9_s1 i => cases hpost; exact hpre
  | res_5_7_9_s1 o => cases hpost; exact trivial
  | req_7_3_3_s1 i => cases hpost; exact hpre
  | res_7_3_3_s1 o => cases hpost; exact trivial
  | req_8_2_2_s1 i => cases hpost; exact hpre
  | res_8_2_2_s1 o => cases hpost; exact trivial
  | req_8_2_3_s1 i => cases hpost; exact hpre
  | res_8_2_3_s1 o => cases hpost; exact trivial
  | req_8_3_2_s1 i => cases hpost; exact hpre
  | res_8_3_2_s1 o => cases hpost; exact trivial
  | req_8_3_3_s1 i => cases hpost; exact hpre
  | res_8_3_3_s1 o => cases hpost; exact trivial

theorem po2_CallSys : Contract.Refines ((((((((ElapseMicroContract).seq DtmfSequenceContract).seq MobileContract).seq NetworkContract).seq FunctionalContract).seq CallContract).seq ConfirmContract).seq StoreContract) CallSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_10_5_1_s1 i => exact h
    | res_10_5_1_s1 o => cases h
    | req_11_3_12_s1 i => exact h
    | res_11_3_12_s1 o => cases h
    | req_11_3_15_s1 i => exact h
    | res_11_3_15_s1 o => cases h
    | req_11_3_8_s1 i => exact h
    | res_11_3_8_s1 o => cases h
    | req_11_3_9_s1 i => exact h
    | res_11_3_9_s1 o => cases h
    | req_11_5_3_s1 i => exact h
    | res_11_5_3_s1 o => cases h
    | req_11_5_4_s1 i => exact h
    | res_11_5_4_s1 o => cases h
    | req_13_5_10i_s1 i => exact h
    | res_13_5_10i_s1 o => cases h
    | req_13_5_2_s2 i => exact h
    | res_13_5_2_s2 o => cases h
    | req_13_5_3_s1 i => exact h
    | res_13_5_3_s1 o => cases h
    | req_13_5_5_s1 i => exact h
    | res_13_5_5_s1 o => cases h
    | req_13_5_7_s1 i => exact h
    | res_13_5_7_s1 o => cases h
    | req_13_5_9_s1 i => exact h
    | res_13_5_9_s1 o => cases h
    | req_14_4_3_s1 i => exact h
    | res_14_4_3_s1 o => cases h
    | req_14_6_1_s1 i => exact h
    | res_14_6_1_s1 o => cases h
    | req_3_3_4_s1 i => exact trace_pre_ElapseMicro_3_3_4_s1 i h
    | res_3_3_4_s1 o => cases h
    | req_3_4_3_s1 i => exact trace_pre_ElapseMicro_3_4_3_s1 i h
    | res_3_4_3_s1 o => cases h
    | req_3_7_2_s1 i => exact h
    | res_3_7_2_s1 o => cases h
    | req_3_7_3_s1 i => exact trace_pre_ElapseMicro_3_7_3_s1 i h
    | res_3_7_3_s1 o => cases h
    | req_3_8_4_s1 i => exact h
    | res_3_8_4_s1 o => cases h
    | req_4_5_21_s1 i => exact h
    | res_4_5_21_s1 o => cases h
    | req_5_3_12_s1 i => exact h
    | res_5_3_12_s1 o => cases h
    | req_5_3_9_s2 i => exact h
    | res_5_3_9_s2 o => cases h
    | req_5_4_11_s1 i => exact h
    | res_5_4_11_s1 o => cases h
    | req_5_4_2_s1 i => exact h
    | res_5_4_2_s1 o => cases h
    | req_5_4_8_s1 i => exact h
    | res_5_4_8_s1 o => cases h
    | req_5_4_9_s1 i => exact h
    | res_5_4_9_s1 o => cases h
    | req_5_5_11_s1 i => exact h
    | res_5_5_11_s1 o => cases h
    | req_5_5_12_s1 i => exact h
    | res_5_5_12_s1 o => cases h
    | req_5_5_20_i1 i => exact h
    | res_5_5_20_i1 o => cases h
    | req_5_5_3_s1 i => exact h
    | res_5_5_3_s1 o => cases h
    | req_5_5_9_s1 i => exact h
    | res_5_5_9_s1 o => cases h
    | req_5_6_3_s1 i => exact h
    | res_5_6_3_s1 o => cases h
    | req_5_6_4i_s1 i => exact h
    | res_5_6_4i_s1 o => cases h
    | req_5_6_5_s1 i => exact h
    | res_5_6_5_s1 o => cases h
    | req_5_7_14_s1 i => exact trace_pre_ElapseMicro_5_7_14_s1 i h
    | res_5_7_14_s1 o => cases h
    | req_5_7_9_s1 i => exact h
    | res_5_7_9_s1 o => cases h
    | req_7_3_3_s1 i => exact h
    | res_7_3_3_s1 o => cases h
    | req_8_2_2_s1 i => exact h
    | res_8_2_2_s1 o => cases h
    | req_8_2_3_s1 i => exact trace_pre_ElapseMicro_8_2_3_s1 i h
    | res_8_2_3_s1 o => cases h
    | req_8_3_2_s1 i => exact h
    | res_8_3_2_s1 o => cases h
    | req_8_3_3_s1 i => exact h
    | res_8_3_3_s1 o => cases h
  · intro m z hpre h
    obtain ⟨y7, ⟨y6, ⟨y5, ⟨y4, ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩ := h
    cases m with
    | req_10_5_1_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Network_10_5_1_s1 i o hpre h4⟩
    | res_10_5_1_s1 o => cases hpre
    | req_11_3_12_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Mobile_11_3_12_s1 i o hpre h3⟩
    | res_11_3_12_s1 o => cases hpre
    | req_11_3_15_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Functional_11_3_15_s1 i o hpre h5⟩
    | res_11_3_15_s1 o => cases hpre
    | req_11_3_8_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Mobile_11_3_8_s1 i o hpre h3⟩
    | res_11_3_8_s1 o => cases hpre
    | req_11_3_9_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Mobile_11_3_9_s1 i o hpre h3⟩
    | res_11_3_9_s1 o => cases hpre
    | req_11_5_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_11_5_3_s1 i o hpre h6⟩
    | res_11_5_3_s1 o => cases hpre
    | req_11_5_4_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_11_5_4_s1 i o hpre h6⟩
    | res_11_5_4_s1 o => cases hpre
    | req_13_5_10i_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_13_5_10i_s1 i o hpre h7⟩
    | res_13_5_10i_s1 o => cases hpre
    | req_13_5_2_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_13_5_2_s2 i o hpre h7⟩
    | res_13_5_2_s2 o => cases hpre
    | req_13_5_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_13_5_3_s1 i o hpre h6⟩
    | res_13_5_3_s1 o => cases hpre
    | req_13_5_5_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_13_5_5_s1 i o hpre h7⟩
    | res_13_5_5_s1 o => cases hpre
    | req_13_5_7_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_13_5_7_s1 i o hpre h7⟩
    | res_13_5_7_s1 o => cases hpre
    | req_13_5_9_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_13_5_9_s1 i o hpre h7⟩
    | res_13_5_9_s1 o => cases hpre
    | req_14_4_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_14_4_3_s1 i o hpre h6⟩
    | res_14_4_3_s1 o => cases hpre
    | req_14_6_1_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Functional_14_6_1_s1 i o hpre h5⟩
    | res_14_6_1_s1 o => cases hpre
    | req_3_3_4_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_3_3_4_s1 i o hpre h1⟩
    | res_3_3_4_s1 o => cases hpre
    | req_3_4_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_3_4_3_s1 i o hpre h1⟩
    | res_3_4_3_s1 o => cases hpre
    | req_3_7_2_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_DtmfSequence_3_7_2_s1 i o hpre h2⟩
    | res_3_7_2_s1 o => cases hpre
    | req_3_7_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_3_7_3_s1 i o hpre h1⟩
    | res_3_7_3_s1 o => cases hpre
    | req_3_8_4_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_DtmfSequence_3_8_4_s1 i o hpre h2⟩
    | res_3_8_4_s1 o => cases hpre
    | req_4_5_21_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_4_5_21_s1 i o hpre h6⟩
    | res_4_5_21_s1 o => cases hpre
    | req_5_3_12_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; obtain ⟨o, rfl, h8⟩ := h8
      exact Exists.intro _ ⟨rfl, trace_post_Store_5_3_12_s1 i o hpre h8⟩
    | res_5_3_12_s1 o => cases hpre
    | req_5_3_9_s2 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Functional_5_3_9_s2 i o hpre h5⟩
    | res_5_3_9_s2 o => cases hpre
    | req_5_4_11_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Functional_5_4_11_s1 i o hpre h5⟩
    | res_5_4_11_s1 o => cases hpre
    | req_5_4_2_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Network_5_4_2_s1 i o hpre h4⟩
    | res_5_4_2_s1 o => cases hpre
    | req_5_4_8_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_5_4_8_s1 i o hpre h7⟩
    | res_5_4_8_s1 o => cases hpre
    | req_5_4_9_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Functional_5_4_9_s1 i o hpre h5⟩
    | res_5_4_9_s1 o => cases hpre
    | req_5_5_11_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; obtain ⟨o, rfl, h8⟩ := h8
      exact Exists.intro _ ⟨rfl, trace_post_Store_5_5_11_s1 i o hpre h8⟩
    | res_5_5_11_s1 o => cases hpre
    | req_5_5_12_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_5_5_12_s1 i o hpre h6⟩
    | res_5_5_12_s1 o => cases hpre
    | req_5_5_20_i1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_5_5_20_i1 i o hpre h6⟩
    | res_5_5_20_i1 o => cases hpre
    | req_5_5_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_5_5_3_s1 i o hpre h6⟩
    | res_5_5_3_s1 o => cases hpre
    | req_5_5_9_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_5_5_9_s1 i o hpre h6⟩
    | res_5_5_9_s1 o => cases hpre
    | req_5_6_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Network_5_6_3_s1 i o hpre h4⟩
    | res_5_6_3_s1 o => cases hpre
    | req_5_6_4i_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_5_6_4i_s1 i o hpre h6⟩
    | res_5_6_4i_s1 o => cases hpre
    | req_5_6_5_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Network_5_6_5_s1 i o hpre h4⟩
    | res_5_6_5_s1 o => cases hpre
    | req_5_7_14_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_5_7_14_s1 i o hpre h1⟩
    | res_5_7_14_s1 o => cases hpre
    | req_5_7_9_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Network_5_7_9_s1 i o hpre h4⟩
    | res_5_7_9_s1 o => cases hpre
    | req_7_3_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Functional_7_3_3_s1 i o hpre h5⟩
    | res_7_3_3_s1 o => cases hpre
    | req_8_2_2_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_DtmfSequence_8_2_2_s1 i o hpre h2⟩
    | res_8_2_2_s1 o => cases hpre
    | req_8_2_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_8_2_3_s1 i o hpre h1⟩
    | res_8_2_3_s1 o => cases hpre
    | req_8_3_2_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_Call_8_3_2_s1 i o hpre h6⟩
    | res_8_3_2_s1 o => cases hpre
    | req_8_3_3_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8
      exact Exists.intro _ ⟨rfl, trace_post_DtmfSequence_8_3_3_s1 i o hpre h2⟩
    | res_8_3_3_s1 o => cases hpre

theorem system_sound_CallSys {f1 : CallSysMsg → CallSysMsg} {f2 : CallSysMsg → CallSysMsg} {f3 : CallSysMsg → CallSysMsg} {f4 : CallSysMsg → CallSysMsg} {f5 : CallSysMsg → CallSysMsg} {f6 : CallSysMsg → CallSysMsg} {f7 : CallSysMsg → CallSysMsg} {f8 : CallSysMsg → CallSysMsg}
    (h1 : ElapseMicroContract.Satisfies f1)
    (h2 : DtmfSequenceContract.Satisfies f2)
    (h3 : MobileContract.Satisfies f3)
    (h4 : NetworkContract.Satisfies f4)
    (h5 : FunctionalContract.Satisfies f5)
    (h6 : CallContract.Satisfies f6)
    (h7 : ConfirmContract.Satisfies f7)
    (h8 : StoreContract.Satisfies f8) :
    CallSysSystemSpec.Satisfies (f8 ∘ (f7 ∘ (f6 ∘ (f5 ∘ (f4 ∘ (f3 ∘ (f2 ∘ f1))))))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_DtmfSequence po1_DtmfSequence_Mobile) po1_Mobile_Network) po1_Network_Functional) po1_Functional_Call) po1_Call_Confirm) po1_Confirm_Store) po2_CallSys (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_DtmfSequence po1_DtmfSequence_Mobile) po1_Mobile_Network) po1_Network_Functional) po1_Functional_Call) po1_Call_Confirm) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_DtmfSequence po1_DtmfSequence_Mobile) po1_Mobile_Network) po1_Network_Functional) po1_Functional_Call) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_DtmfSequence po1_DtmfSequence_Mobile) po1_Mobile_Network) po1_Network_Functional) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_DtmfSequence po1_DtmfSequence_Mobile) po1_Mobile_Network) (Contract.seq_sound (Contract.compat_seq po1_ElapseMicro_DtmfSequence po1_DtmfSequence_Mobile) (Contract.seq_sound po1_ElapseMicro_DtmfSequence h1 h2) h3) h4) h5) h6) h7) h8
