import ContractForge
open ContractForge

-- L1 architecture of CommandSys (generated; statements by the harness)

-- locked context sha 9004b20b4af7; chain: MaxUser → Command → Operation → Subsystem

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_2_10_i7
-- 2.10/I7
structure Subsystem where
  name : String
  status : String
  deriving DecidableEq, Repr

structure Input where
  subsystems : List Subsystem
  deriving DecidableEq, Repr

structure Output where
  subsystems : List Subsystem
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystems.Nodup ∧
                  ∀ s ∈ i.subsystems, s.status = "active" ∨ s.status = "inactive"
  post := fun i o => o.subsystems = i.subsystems.filter (fun s => s.status = "active" ∨ s.status = "inactive")
end L0_2_10_i7

namespace L0_2_10_s4
-- 2.10/S4
structure Input where
  criticalResource : Nat
  allocatedUsers   : List Nat
  maxUsers         : Nat
  deriving DecidableEq, Repr

structure Output where
  allocatedUsers   : List Nat
  maxUsers         : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.maxUsers > 0
  post := fun i o => o.maxUsers = i.maxUsers ∧
                     (o.allocatedUsers.length ≤ i.maxUsers) ∧
                     (∀ u ∈ o.allocatedUsers, u ∈ i.allocatedUsers) ∧
                     (o.allocatedUsers.length < i.allocatedUsers.length →
                      o.allocatedUsers.length = i.maxUsers) ∧
                     (o.allocatedUsers.length = i.allocatedUsers.length →
                      o.allocatedUsers = i.allocatedUsers)
end L0_2_10_s4

namespace L0_2_12_s1
-- 2.12/S1
structure Input where
  telescopeId : Nat
  deriving DecidableEq, Repr

structure Output where
  testPassed : Bool
  deriving DecidableEq, Repr

-- IMPL: Gemini8mTelescopeSystemPerformance
def Gemini8mTelescopeSystemPerformance (telescopeId : Nat) : Bool := true

-- IMPL: Gemini8mTelescopeSoftwarePerformance
def Gemini8mTelescopeSoftwarePerformance (telescopeId : Nat) : Bool := true

def Spec : Contract Input Output where
  pre  := fun i => i.telescopeId ≠ 0
  post := fun i o => o.testPassed ↔
    (i.telescopeId = 1 → ¬ Gemini8mTelescopeSystemPerformance i.telescopeId) ∧
    (i.telescopeId = 2 → Gemini8mTelescopeSoftwarePerformance i.telescopeId)
end L0_2_12_s1

namespace L0_2_6_3_i6
-- 2.6.3/I6
structure Operation where
  id     : Nat
  filter : List String
  deriving DecidableEq, Repr

structure Input where
  ops : List Operation
  deriving DecidableEq, Repr

structure Output where
  ops : List Operation
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ops.Nodup
  post := fun i o => o.ops = i.ops.filter (fun op => op.filter.Nodup)
end L0_2_6_3_i6

namespace L0_2_6_3_s17
-- 2.6.3/S17
structure Input where
  visitorId : String
  deriving DecidableEq, Repr

structure Output where
  recognized : Bool
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visitorId ≠ ""
  post := fun i o => (o.recognized = true ↔ i.visitorId = "1234567890") ∧
                     (o.recognized = false → o.message = "Visitor not recognized")
end L0_2_6_3_s17

namespace L0_2_7_1_s6
-- 2.7.1/S6
structure Input where
  command : String
  accepted : Bool
  transmitted : Bool
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.accepted = true ∧
                     o.transmitted = true ∧
                     (o.accepted = i.accepted) ∧
                     (o.transmitted = i.transmitted)
end L0_2_7_1_s6

namespace L0_3_1_1_s1
-- 3.1.1/S1
structure Command where
  type  : String
  params: String
  deriving DecidableEq, Repr

structure Reply where
  status : String
  data   : String
  deriving DecidableEq, Repr

structure Input where
  command : Command
  deriving DecidableEq, Repr

structure Output where
  reply   : Reply
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command.type ≠ ""
  post := fun i o => o.reply.status = "OK" ↔
                     (i.command.type = "TELESCOPE" ∨ i.command.type = "INSTRUMENT")
end L0_3_1_1_s1

namespace L0_3_2_5_s6
-- 3.2.5/S6
structure Input where
  subsystems : List String
  deriving DecidableEq, Repr

structure Output where
  selected : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystems.Nodup
  post := fun i o => o.selected.length ≤ i.subsystems.length ∧
                     (∀ s ∈ o.selected, s ∈ i.subsystems) ∧
                     (o.selected.Nodup ↔ o.selected.length = i.subsystems.length) ∧
                     (o.selected = i.subsystems → o.selected.length = i.subsystems.length) ∧
                     (o.selected ≠ i.subsystems → o.selected.length < i.subsystems.length)
end L0_3_2_5_s6

namespace L0_3_3_4_1_i1
-- 3.3.4.1/I1
structure Input where
  command : String
  deriving DecidableEq, Repr

structure Output where
  reply   : String
  status  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ ""
  post := fun i o => o.status = true ↔
    (o.reply = "OK" ∧ i.command = "sync") ∨
    (o.reply = "ACK" ∧ i.command = "coord") ∨
    (o.reply = "NACK" ∧ i.command = "error") ∧
    o.reply ≠ i.command
end L0_3_3_4_1_i1

namespace L0_3_3_4_1_i3
-- 3.3.4.1/I3
structure Input where
  command : String
  status  : String
  deriving DecidableEq, Repr

structure Output where
  commandAck : String
  statusAck  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ "" ∧ i.status ≠ ""
  post := fun i o => (o.commandAck = i.command) ∧
                     (o.statusAck = i.status) ∧
                     (o.commandAck = i.command → o.statusAck = i.status) ∧
                     (o.statusAck = i.status → o.commandAck = i.command)
end L0_3_3_4_1_i3

namespace L0_3_4_1_s8
-- 3.4.1/S8
structure Input where
  maxUsers : Nat
  currentUsers : Nat
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  currentUsers : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.maxUsers
  post := fun i o => (o.accepted = true ↔ i.currentUsers < i.maxUsers) ∧
                     (o.accepted = false → o.currentUsers = i.currentUsers + 1)
end L0_3_4_1_s8

namespace L0_3_5_4_1_i1
-- 3.5.4.1/I1
structure Input where
  subsystemOperational : Bool
  powerSupplyLevel     : Nat
  temperature          : Nat
  performance          : Nat
  commandResponse      : Bool
  deriving DecidableEq, Repr

structure Output where
  subsystemOperational : Bool
  powerSupplyLevel     : Nat
  temperature          : Nat
  performance          : Nat
  commandResponse      : Bool
  problemDetected      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystemOperational
  post := fun i o => o.subsystemOperational = i.subsystemOperational ∧
                     o.powerSupplyLevel = i.powerSupplyLevel ∧
                     o.temperature = i.temperature ∧
                     o.performance = i.performance ∧
                     o.commandResponse = i.commandResponse ∧
                     (o.problemDetected = true ↔
                      (i.powerSupplyLevel ≤ 50 ∨ i.temperature ≥ 80 ∨
                       i.performance ≤ 70 ∨ ¬i.commandResponse))
end L0_3_5_4_1_i1

namespace L0_3_5_4_i2
-- 3.5.4/I2
structure Input where
  currentCapabilities : Nat
  currentPerformance  : Nat
  upgradeAreas        : List String
  estimatedEffort     : Nat
  estimatedResources  : Nat
  deriving DecidableEq, Repr

structure Output where
  upgradedCapabilities : Nat
  upgradedPerformance  : Nat
  deriving DecidableEq, Repr

-- IMPL: Upgrade process

def Spec : Contract Input Output where
  pre  := fun i => i.currentCapabilities ≥ 1 ∧ i.currentPerformance ≥ 1 ∧
                  i.estimatedEffort ≥ 1 ∧ i.estimatedResources ≥ 1
  post := fun i o => o.upgradedCapabilities = i.currentCapabilities + 1 ∧
                     o.upgradedPerformance = i.currentPerformance + 1 ∧
                     (i.estimatedEffort = 0 → o.upgradedCapabilities = i.currentCapabilities ∧
                      o.upgradedPerformance = i.currentPerformance)
end L0_3_5_4_i2

namespace L0_3_5_6_2_s3
-- 3.5.6.2/S3
structure Input where
  subsystemStatus : String
  dangerDetected  : Bool
  deriving DecidableEq, Repr

structure Output where
  dangerReported : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystemStatus ≠ "" ∧ i.dangerDetected
  post := fun i o => o.dangerReported = true ∧
                     (o.dangerReported = i.dangerDetected)
end L0_3_5_6_2_s3

namespace L0_3_5_9_s6
-- 3.5.9/S6
structure Input where
  subsystemA : String
  subsystemB : String
  deriving DecidableEq, Repr

structure Output where
  subsystemA : String
  subsystemB : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.subsystemA = i.subsystemA ∧
                     o.subsystemB = i.subsystemB
end L0_3_5_9_s6

namespace L0_4_2_4_1_i4
-- 4.2.4.1/I4
structure Input where
  exposureTimes : List Nat
  availableTime : Nat
  deriving DecidableEq, Repr

structure Output where
  performance : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.exposureTimes.Nodup ∧ 0 < i.availableTime
  post := fun i o => o.performance = (i.exposureTimes.sum / i.availableTime) * 100
end L0_4_2_4_1_i4

namespace L0_4_3_1_2_2_s5
-- 4.3.1.2.2/S5
structure Input where
  clientID : Nat
  serverIDs : List Nat
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  clientID : Nat
  serverIDs : List Nat
  responses : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.clientID ≠ 0 ∧ i.serverIDs.Nodup ∧ i.messages.Nodup
  post := fun i o => o.clientID = i.clientID ∧
                     o.serverIDs = i.serverIDs ∧
                     o.responses.length = i.messages.length ∧
                     ∀ j ∈ i.messages, o.responses.contains j ∧
                     (o.responses = i.messages ↔ i.messages.length = o.responses.length)
end L0_4_3_1_2_2_s5

namespace L0_4_3_3_i3
-- 4.3.3/I3
structure Input where
  applicationType : String
  deriving DecidableEq, Repr

structure Output where
  workIncluded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.workIncluded = true ↔
    (i.applicationType = "IOC Database" ∨
     i.applicationType = "IOC" ∨
     i.applicationType = "OPI SNC" ∨
     i.applicationType = "Files associated with OPI" ∨
     i.applicationType = "Channel Access Tools")
end L0_4_3_3_i3

/-- Messages of CommandSys: a request to and a response from each operation. -/
inductive CommandSysMsg where
  | req_2_10_i7 (i : L0_2_10_i7.Input)
  | res_2_10_i7 (o : L0_2_10_i7.Output)
  | req_2_10_s4 (i : L0_2_10_s4.Input)
  | res_2_10_s4 (o : L0_2_10_s4.Output)
  | req_2_12_s1 (i : L0_2_12_s1.Input)
  | res_2_12_s1 (o : L0_2_12_s1.Output)
  | req_2_6_3_i6 (i : L0_2_6_3_i6.Input)
  | res_2_6_3_i6 (o : L0_2_6_3_i6.Output)
  | req_2_6_3_s17 (i : L0_2_6_3_s17.Input)
  | res_2_6_3_s17 (o : L0_2_6_3_s17.Output)
  | req_2_7_1_s6 (i : L0_2_7_1_s6.Input)
  | res_2_7_1_s6 (o : L0_2_7_1_s6.Output)
  | req_3_1_1_s1 (i : L0_3_1_1_s1.Input)
  | res_3_1_1_s1 (o : L0_3_1_1_s1.Output)
  | req_3_2_5_s6 (i : L0_3_2_5_s6.Input)
  | res_3_2_5_s6 (o : L0_3_2_5_s6.Output)
  | req_3_3_4_1_i1 (i : L0_3_3_4_1_i1.Input)
  | res_3_3_4_1_i1 (o : L0_3_3_4_1_i1.Output)
  | req_3_3_4_1_i3 (i : L0_3_3_4_1_i3.Input)
  | res_3_3_4_1_i3 (o : L0_3_3_4_1_i3.Output)
  | req_3_4_1_s8 (i : L0_3_4_1_s8.Input)
  | res_3_4_1_s8 (o : L0_3_4_1_s8.Output)
  | req_3_5_4_1_i1 (i : L0_3_5_4_1_i1.Input)
  | res_3_5_4_1_i1 (o : L0_3_5_4_1_i1.Output)
  | req_3_5_4_i2 (i : L0_3_5_4_i2.Input)
  | res_3_5_4_i2 (o : L0_3_5_4_i2.Output)
  | req_3_5_6_2_s3 (i : L0_3_5_6_2_s3.Input)
  | res_3_5_6_2_s3 (o : L0_3_5_6_2_s3.Output)
  | req_3_5_9_s6 (i : L0_3_5_9_s6.Input)
  | res_3_5_9_s6 (o : L0_3_5_9_s6.Output)
  | req_4_2_4_1_i4 (i : L0_4_2_4_1_i4.Input)
  | res_4_2_4_1_i4 (o : L0_4_2_4_1_i4.Output)
  | req_4_3_1_2_2_s5 (i : L0_4_3_1_2_2_s5.Input)
  | res_4_3_1_2_2_s5 (o : L0_4_3_1_2_2_s5.Output)
  | req_4_3_3_i3 (i : L0_4_3_3_i3.Input)
  | res_4_3_3_i3 (o : L0_4_3_3_i3.Output)

/-- The system spec of CommandSys: every L0 spec of the group, one case per operation. -/
def CommandSysSystemSpec : Contract CommandSysMsg CommandSysMsg where
  pre := fun m => match m with
    | .req_2_10_i7 i => L0_2_10_i7.Spec.pre i
    | .req_2_10_s4 i => L0_2_10_s4.Spec.pre i
    | .req_2_12_s1 i => L0_2_12_s1.Spec.pre i
    | .req_2_6_3_i6 i => L0_2_6_3_i6.Spec.pre i
    | .req_2_6_3_s17 i => L0_2_6_3_s17.Spec.pre i
    | .req_2_7_1_s6 i => L0_2_7_1_s6.Spec.pre i
    | .req_3_1_1_s1 i => L0_3_1_1_s1.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_4_1_i1 i => L0_3_3_4_1_i1.Spec.pre i
    | .req_3_3_4_1_i3 i => L0_3_3_4_1_i3.Spec.pre i
    | .req_3_4_1_s8 i => L0_3_4_1_s8.Spec.pre i
    | .req_3_5_4_1_i1 i => L0_3_5_4_1_i1.Spec.pre i
    | .req_3_5_4_i2 i => L0_3_5_4_i2.Spec.pre i
    | .req_3_5_6_2_s3 i => L0_3_5_6_2_s3.Spec.pre i
    | .req_3_5_9_s6 i => L0_3_5_9_s6.Spec.pre i
    | .req_4_2_4_1_i4 i => L0_4_2_4_1_i4.Spec.pre i
    | .req_4_3_1_2_2_s5 i => L0_4_3_1_2_2_s5.Spec.pre i
    | .req_4_3_3_i3 i => L0_4_3_3_i3.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_2_10_i7 i => ∃ o, m' = .res_2_10_i7 o ∧ L0_2_10_i7.Spec.post i o
    | .req_2_10_s4 i => ∃ o, m' = .res_2_10_s4 o ∧ L0_2_10_s4.Spec.post i o
    | .req_2_12_s1 i => ∃ o, m' = .res_2_12_s1 o ∧ L0_2_12_s1.Spec.post i o
    | .req_2_6_3_i6 i => ∃ o, m' = .res_2_6_3_i6 o ∧ L0_2_6_3_i6.Spec.post i o
    | .req_2_6_3_s17 i => ∃ o, m' = .res_2_6_3_s17 o ∧ L0_2_6_3_s17.Spec.post i o
    | .req_2_7_1_s6 i => ∃ o, m' = .res_2_7_1_s6 o ∧ L0_2_7_1_s6.Spec.post i o
    | .req_3_1_1_s1 i => ∃ o, m' = .res_3_1_1_s1 o ∧ L0_3_1_1_s1.Spec.post i o
    | .req_3_2_5_s6 i => ∃ o, m' = .res_3_2_5_s6 o ∧ L0_3_2_5_s6.Spec.post i o
    | .req_3_3_4_1_i1 i => ∃ o, m' = .res_3_3_4_1_i1 o ∧ L0_3_3_4_1_i1.Spec.post i o
    | .req_3_3_4_1_i3 i => ∃ o, m' = .res_3_3_4_1_i3 o ∧ L0_3_3_4_1_i3.Spec.post i o
    | .req_3_4_1_s8 i => ∃ o, m' = .res_3_4_1_s8 o ∧ L0_3_4_1_s8.Spec.post i o
    | .req_3_5_4_1_i1 i => ∃ o, m' = .res_3_5_4_1_i1 o ∧ L0_3_5_4_1_i1.Spec.post i o
    | .req_3_5_4_i2 i => ∃ o, m' = .res_3_5_4_i2 o ∧ L0_3_5_4_i2.Spec.post i o
    | .req_3_5_6_2_s3 i => ∃ o, m' = .res_3_5_6_2_s3 o ∧ L0_3_5_6_2_s3.Spec.post i o
    | .req_3_5_9_s6 i => ∃ o, m' = .res_3_5_9_s6 o ∧ L0_3_5_9_s6.Spec.post i o
    | .req_4_2_4_1_i4 i => ∃ o, m' = .res_4_2_4_1_i4 o ∧ L0_4_2_4_1_i4.Spec.post i o
    | .req_4_3_1_2_2_s5 i => ∃ o, m' = .res_4_3_1_2_2_s5 o ∧ L0_4_3_1_2_2_s5.Spec.post i o
    | .req_4_3_3_i3 i => ∃ o, m' = .res_4_3_3_i3 o ∧ L0_4_3_3_i3.Spec.post i o
    | _ => False

-- ===== component MaxUser =====

def MaxUser_pre_2_10_s4 (i : L0_2_10_s4.Input) : Prop := i.maxUsers > 0
def MaxUser_post_2_10_s4 (i : L0_2_10_s4.Input) (o : L0_2_10_s4.Output) : Prop := 
  o.maxUsers = i.maxUsers ∧
  (o.allocatedUsers.length ≤ i.maxUsers) ∧
  (∀ u ∈ o.allocatedUsers, u ∈ i.allocatedUsers) ∧
  (o.allocatedUsers.length < i.allocatedUsers.length →
   o.allocatedUsers.length = i.maxUsers) ∧
  (o.allocatedUsers.length = i.allocatedUsers.length →
   o.allocatedUsers = i.allocatedUsers)

def MaxUser_pre_3_4_1_s8 (i : L0_3_4_1_s8.Input) : Prop := 0 < i.maxUsers
def MaxUser_post_3_4_1_s8 (i : L0_3_4_1_s8.Input) (o : L0_3_4_1_s8.Output) : Prop :=
  (o.accepted = true ↔ i.currentUsers < i.maxUsers) ∧
  (o.accepted = false → o.currentUsers = i.currentUsers + 1)

/-- Component MaxUser: owns 2.10/S4, 3.4.1/S8. -/
def MaxUserContract : Contract CommandSysMsg CommandSysMsg where
  pre := fun m => match m with
    | .req_2_10_i7 i => L0_2_10_i7.Spec.pre i
    | .req_2_10_s4 i => MaxUser_pre_2_10_s4 i
    | .req_2_12_s1 i => L0_2_12_s1.Spec.pre i
    | .req_2_6_3_i6 i => L0_2_6_3_i6.Spec.pre i
    | .req_2_6_3_s17 i => L0_2_6_3_s17.Spec.pre i
    | .req_2_7_1_s6 i => L0_2_7_1_s6.Spec.pre i
    | .req_3_1_1_s1 i => L0_3_1_1_s1.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_4_1_i1 i => L0_3_3_4_1_i1.Spec.pre i
    | .req_3_3_4_1_i3 i => L0_3_3_4_1_i3.Spec.pre i
    | .req_3_4_1_s8 i => MaxUser_pre_3_4_1_s8 i
    | .req_3_5_4_1_i1 i => L0_3_5_4_1_i1.Spec.pre i
    | .req_3_5_4_i2 i => L0_3_5_4_i2.Spec.pre i
    | .req_3_5_6_2_s3 i => L0_3_5_6_2_s3.Spec.pre i
    | .req_3_5_9_s6 i => L0_3_5_9_s6.Spec.pre i
    | .req_4_2_4_1_i4 i => L0_4_2_4_1_i4.Spec.pre i
    | .req_4_3_1_2_2_s5 i => L0_4_3_1_2_2_s5.Spec.pre i
    | .req_4_3_3_i3 i => L0_4_3_3_i3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_10_s4 i => ∃ o, m' = .res_2_10_s4 o ∧ MaxUser_post_2_10_s4 i o
    | .req_3_4_1_s8 i => ∃ o, m' = .res_3_4_1_s8 o ∧ MaxUser_post_3_4_1_s8 i o
    | _ => m' = m

theorem trace_pre_MaxUser_2_10_s4 : ∀ i : L0_2_10_s4.Input, L0_2_10_s4.Spec.pre i → MaxUser_pre_2_10_s4 i := by
  intros
  first
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; done)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; omega)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; decide)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; grind)
  | (unfold MaxUser_pre_2_10_s4 MaxUser_post_2_10_s4 at *; simp_all; done)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8])

theorem trace_post_MaxUser_2_10_s4 : ∀ (i : L0_2_10_s4.Input) (o : L0_2_10_s4.Output), L0_2_10_s4.Spec.pre i → MaxUser_post_2_10_s4 i o → L0_2_10_s4.Spec.post i o := by
  intros
  first
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; done)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; omega)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; decide)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8]; grind)
  | (unfold MaxUser_pre_2_10_s4 MaxUser_post_2_10_s4 at *; simp_all; done)
  | (simp_all [MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4, L0_2_10_s4.Spec, MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8])

theorem trace_pre_MaxUser_3_4_1_s8 : ∀ i : L0_3_4_1_s8.Input, L0_3_4_1_s8.Spec.pre i → MaxUser_pre_3_4_1_s8 i := by
  intros
  first
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; done)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; omega)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; decide)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; grind)
  | (unfold MaxUser_pre_3_4_1_s8 MaxUser_post_3_4_1_s8 at *; simp_all; done)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4])

theorem trace_post_MaxUser_3_4_1_s8 : ∀ (i : L0_3_4_1_s8.Input) (o : L0_3_4_1_s8.Output), L0_3_4_1_s8.Spec.pre i → MaxUser_post_3_4_1_s8 i o → L0_3_4_1_s8.Spec.post i o := by
  intros
  first
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; done)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; omega)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; decide)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4]; grind)
  | (unfold MaxUser_pre_3_4_1_s8 MaxUser_post_3_4_1_s8 at *; simp_all; done)
  | (simp_all [MaxUser_pre_3_4_1_s8, MaxUser_post_3_4_1_s8, L0_3_4_1_s8.Spec, MaxUser_pre_2_10_s4, MaxUser_post_2_10_s4])

-- ===== component Command =====

def Command_pre_2_7_1_s6 (i : L0_2_7_1_s6.Input) : Prop := True
def Command_post_2_7_1_s6 (i : L0_2_7_1_s6.Input) (o : L0_2_7_1_s6.Output) : Prop := 
  o.accepted = true ∧
  o.transmitted = true ∧
  (o.accepted = i.accepted) ∧
  (o.transmitted = i.transmitted)

def Command_pre_3_1_1_s1 (i : L0_3_1_1_s1.Input) : Prop := i.command.type ≠ ""
def Command_post_3_1_1_s1 (i : L0_3_1_1_s1.Input) (o : L0_3_1_1_s1.Output) : Prop := o.reply.status = "OK" ↔ (i.command.type = "TELESCOPE" ∨ i.command.type = "INSTRUMENT")

def Command_pre_3_3_4_1_i1 (i : L0_3_3_4_1_i1.Input) : Prop := i.command ≠ ""
def Command_post_3_3_4_1_i1 (i : L0_3_3_4_1_i1.Input) (o : L0_3_3_4_1_i1.Output) : Prop :=
  o.status = true ↔
  (o.reply = "OK" ∧ i.command = "sync") ∨
  (o.reply = "ACK" ∧ i.command = "coord") ∨
  (o.reply = "NACK" ∧ i.command = "error") ∧
  o.reply ≠ i.command

def Command_pre_3_3_4_1_i3 (i : L0_3_3_4_1_i3.Input) : Prop := i.command ≠ "" ∧ i.status ≠ ""
def Command_post_3_3_4_1_i3 (i : L0_3_3_4_1_i3.Input) (o : L0_3_3_4_1_i3.Output) : Prop :=
  (o.commandAck = i.command) ∧
  (o.statusAck = i.status) ∧
  (o.commandAck = i.command → o.statusAck = i.status) ∧
  (o.statusAck = i.status → o.commandAck = i.command)

def Command_pre_3_5_6_2_s3 (i : L0_3_5_6_2_s3.Input) : Prop := i.subsystemStatus ≠ "" ∧ i.dangerDetected
def Command_post_3_5_6_2_s3 (i : L0_3_5_6_2_s3.Input) (o : L0_3_5_6_2_s3.Output) : Prop := o.dangerReported = true ∧ o.dangerReported = i.dangerDetected

def Command_pre_4_3_3_i3 (i : L0_4_3_3_i3.Input) : Prop := True
def Command_post_4_3_3_i3 (i : L0_4_3_3_i3.Input) (o : L0_4_3_3_i3.Output) : Prop := 
  o.workIncluded = true ↔
  (i.applicationType = "IOC Database" ∨
   i.applicationType = "IOC" ∨
   i.applicationType = "OPI SNC" ∨
   i.applicationType = "Files associated with OPI" ∨
   i.applicationType = "Channel Access Tools")

/-- Component Command: owns 2.7.1/S6, 3.1.1/S1, 3.3.4.1/I1, 3.3.4.1/I3, 3.5.6.2/S3, 4.3.3/I3. -/
def CommandContract : Contract CommandSysMsg CommandSysMsg where
  pre := fun m => match m with
    | .req_2_10_i7 i => L0_2_10_i7.Spec.pre i
    | .req_2_10_s4 i => L0_2_10_s4.Spec.pre i
    | .req_2_12_s1 i => L0_2_12_s1.Spec.pre i
    | .req_2_6_3_i6 i => L0_2_6_3_i6.Spec.pre i
    | .req_2_6_3_s17 i => L0_2_6_3_s17.Spec.pre i
    | .req_2_7_1_s6 i => Command_pre_2_7_1_s6 i
    | .req_3_1_1_s1 i => Command_pre_3_1_1_s1 i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_4_1_i1 i => Command_pre_3_3_4_1_i1 i
    | .req_3_3_4_1_i3 i => Command_pre_3_3_4_1_i3 i
    | .req_3_4_1_s8 i => L0_3_4_1_s8.Spec.pre i
    | .req_3_5_4_1_i1 i => L0_3_5_4_1_i1.Spec.pre i
    | .req_3_5_4_i2 i => L0_3_5_4_i2.Spec.pre i
    | .req_3_5_6_2_s3 i => Command_pre_3_5_6_2_s3 i
    | .req_3_5_9_s6 i => L0_3_5_9_s6.Spec.pre i
    | .req_4_2_4_1_i4 i => L0_4_2_4_1_i4.Spec.pre i
    | .req_4_3_1_2_2_s5 i => L0_4_3_1_2_2_s5.Spec.pre i
    | .req_4_3_3_i3 i => Command_pre_4_3_3_i3 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_7_1_s6 i => ∃ o, m' = .res_2_7_1_s6 o ∧ Command_post_2_7_1_s6 i o
    | .req_3_1_1_s1 i => ∃ o, m' = .res_3_1_1_s1 o ∧ Command_post_3_1_1_s1 i o
    | .req_3_3_4_1_i1 i => ∃ o, m' = .res_3_3_4_1_i1 o ∧ Command_post_3_3_4_1_i1 i o
    | .req_3_3_4_1_i3 i => ∃ o, m' = .res_3_3_4_1_i3 o ∧ Command_post_3_3_4_1_i3 i o
    | .req_3_5_6_2_s3 i => ∃ o, m' = .res_3_5_6_2_s3 o ∧ Command_post_3_5_6_2_s3 i o
    | .req_4_3_3_i3 i => ∃ o, m' = .res_4_3_3_i3 o ∧ Command_post_4_3_3_i3 i o
    | _ => m' = m

theorem trace_pre_Command_2_7_1_s6 : ∀ i : L0_2_7_1_s6.Input, L0_2_7_1_s6.Spec.pre i → Command_pre_2_7_1_s6 i := by
  intros
  first
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_2_7_1_s6 Command_post_2_7_1_s6 at *; simp_all; done)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_post_Command_2_7_1_s6 : ∀ (i : L0_2_7_1_s6.Input) (o : L0_2_7_1_s6.Output), L0_2_7_1_s6.Spec.pre i → Command_post_2_7_1_s6 i o → L0_2_7_1_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_2_7_1_s6 Command_post_2_7_1_s6 at *; simp_all; done)
  | (simp_all [Command_pre_2_7_1_s6, Command_post_2_7_1_s6, L0_2_7_1_s6.Spec, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_pre_Command_3_1_1_s1 : ∀ i : L0_3_1_1_s1.Input, L0_3_1_1_s1.Spec.pre i → Command_pre_3_1_1_s1 i := by
  intros
  first
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_1_1_s1 Command_post_3_1_1_s1 at *; simp_all; done)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_post_Command_3_1_1_s1 : ∀ (i : L0_3_1_1_s1.Input) (o : L0_3_1_1_s1.Output), L0_3_1_1_s1.Spec.pre i → Command_post_3_1_1_s1 i o → L0_3_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_1_1_s1 Command_post_3_1_1_s1 at *; simp_all; done)
  | (simp_all [Command_pre_3_1_1_s1, Command_post_3_1_1_s1, L0_3_1_1_s1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_pre_Command_3_3_4_1_i1 : ∀ i : L0_3_3_4_1_i1.Input, L0_3_3_4_1_i1.Spec.pre i → Command_pre_3_3_4_1_i1 i := by
  intros
  first
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_3_4_1_i1 Command_post_3_3_4_1_i1 at *; simp_all; done)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_post_Command_3_3_4_1_i1 : ∀ (i : L0_3_3_4_1_i1.Input) (o : L0_3_3_4_1_i1.Output), L0_3_3_4_1_i1.Spec.pre i → Command_post_3_3_4_1_i1 i o → L0_3_3_4_1_i1.Spec.post i o := by
  intros
  first
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_3_4_1_i1 Command_post_3_3_4_1_i1 at *; simp_all; done)
  | (simp_all [Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, L0_3_3_4_1_i1.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_pre_Command_3_3_4_1_i3 : ∀ i : L0_3_3_4_1_i3.Input, L0_3_3_4_1_i3.Spec.pre i → Command_pre_3_3_4_1_i3 i := by
  intros
  first
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_3_4_1_i3 Command_post_3_3_4_1_i3 at *; simp_all; done)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_post_Command_3_3_4_1_i3 : ∀ (i : L0_3_3_4_1_i3.Input) (o : L0_3_3_4_1_i3.Output), L0_3_3_4_1_i3.Spec.pre i → Command_post_3_3_4_1_i3 i o → L0_3_3_4_1_i3.Spec.post i o := by
  intros
  first
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_3_4_1_i3 Command_post_3_3_4_1_i3 at *; simp_all; done)
  | (simp_all [Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, L0_3_3_4_1_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_pre_Command_3_5_6_2_s3 : ∀ i : L0_3_5_6_2_s3.Input, L0_3_5_6_2_s3.Spec.pre i → Command_pre_3_5_6_2_s3 i := by
  intros
  first
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_5_6_2_s3 Command_post_3_5_6_2_s3 at *; simp_all; done)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_post_Command_3_5_6_2_s3 : ∀ (i : L0_3_5_6_2_s3.Input) (o : L0_3_5_6_2_s3.Output), L0_3_5_6_2_s3.Spec.pre i → Command_post_3_5_6_2_s3 i o → L0_3_5_6_2_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; done)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; omega)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; decide)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3]; grind)
  | (unfold Command_pre_3_5_6_2_s3 Command_post_3_5_6_2_s3 at *; simp_all; done)
  | (simp_all [Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3, L0_3_5_6_2_s3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_4_3_3_i3, Command_post_4_3_3_i3])

theorem trace_pre_Command_4_3_3_i3 : ∀ i : L0_4_3_3_i3.Input, L0_4_3_3_i3.Spec.pre i → Command_pre_4_3_3_i3 i := by
  intros
  first
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; done)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; omega)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; decide)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; grind)
  | (unfold Command_pre_4_3_3_i3 Command_post_4_3_3_i3 at *; simp_all; done)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3])

theorem trace_post_Command_4_3_3_i3 : ∀ (i : L0_4_3_3_i3.Input) (o : L0_4_3_3_i3.Output), L0_4_3_3_i3.Spec.pre i → Command_post_4_3_3_i3 i o → L0_4_3_3_i3.Spec.post i o := by
  intros
  first
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; done)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; omega)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; decide)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3]; grind)
  | (unfold Command_pre_4_3_3_i3 Command_post_4_3_3_i3 at *; simp_all; done)
  | (simp_all [Command_pre_4_3_3_i3, Command_post_4_3_3_i3, L0_4_3_3_i3.Spec, Command_pre_2_7_1_s6, Command_post_2_7_1_s6, Command_pre_3_1_1_s1, Command_post_3_1_1_s1, Command_pre_3_3_4_1_i1, Command_post_3_3_4_1_i1, Command_pre_3_3_4_1_i3, Command_post_3_3_4_1_i3, Command_pre_3_5_6_2_s3, Command_post_3_5_6_2_s3])

-- ===== component Operation =====

def Operation_pre_2_6_3_i6 (i : L0_2_6_3_i6.Input) : Prop := i.ops.Nodup
def Operation_post_2_6_3_i6 (i : L0_2_6_3_i6.Input) (o : L0_2_6_3_i6.Output) : Prop := o.ops = i.ops.filter (fun op => op.filter.Nodup)

def Operation_pre_2_6_3_s17 (i : L0_2_6_3_s17.Input) : Prop := i.visitorId ≠ ""
def Operation_post_2_6_3_s17 (i : L0_2_6_3_s17.Input) (o : L0_2_6_3_s17.Output) : Prop := 
  (o.recognized = true ↔ i.visitorId = "1234567890") ∧
  (o.recognized = false → o.message = "Visitor not recognized")

def Operation_pre_4_3_1_2_2_s5 (i : L0_4_3_1_2_2_s5.Input) : Prop := i.clientID ≠ 0 ∧ i.serverIDs.Nodup ∧ i.messages.Nodup
def Operation_post_4_3_1_2_2_s5 (i : L0_4_3_1_2_2_s5.Input) (o : L0_4_3_1_2_2_s5.Output) : Prop := 
  o.clientID = i.clientID ∧
  o.serverIDs = i.serverIDs ∧
  o.responses.length = i.messages.length ∧
  ∀ j ∈ i.messages, o.responses.contains j ∧
  (o.responses = i.messages ↔ i.messages.length = o.responses.length)

-- harness fallback for 2.12/S1 (no valid contract from the model): its contract is its L0 spec
def Operation_pre_2_12_s1 (i : L0_2_12_s1.Input) : Prop := L0_2_12_s1.Spec.pre i
def Operation_post_2_12_s1 (i : L0_2_12_s1.Input) (o : L0_2_12_s1.Output) : Prop := L0_2_12_s1.Spec.post i o

/-- Component Operation: owns 2.12/S1, 2.6.3/I6, 2.6.3/S17, 4.3.1.2.2/S5. -/
def OperationContract : Contract CommandSysMsg CommandSysMsg where
  pre := fun m => match m with
    | .req_2_10_i7 i => L0_2_10_i7.Spec.pre i
    | .req_2_10_s4 i => L0_2_10_s4.Spec.pre i
    | .req_2_12_s1 i => Operation_pre_2_12_s1 i
    | .req_2_6_3_i6 i => Operation_pre_2_6_3_i6 i
    | .req_2_6_3_s17 i => Operation_pre_2_6_3_s17 i
    | .req_2_7_1_s6 i => L0_2_7_1_s6.Spec.pre i
    | .req_3_1_1_s1 i => L0_3_1_1_s1.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_4_1_i1 i => L0_3_3_4_1_i1.Spec.pre i
    | .req_3_3_4_1_i3 i => L0_3_3_4_1_i3.Spec.pre i
    | .req_3_4_1_s8 i => L0_3_4_1_s8.Spec.pre i
    | .req_3_5_4_1_i1 i => L0_3_5_4_1_i1.Spec.pre i
    | .req_3_5_4_i2 i => L0_3_5_4_i2.Spec.pre i
    | .req_3_5_6_2_s3 i => L0_3_5_6_2_s3.Spec.pre i
    | .req_3_5_9_s6 i => L0_3_5_9_s6.Spec.pre i
    | .req_4_2_4_1_i4 i => L0_4_2_4_1_i4.Spec.pre i
    | .req_4_3_1_2_2_s5 i => Operation_pre_4_3_1_2_2_s5 i
    | .req_4_3_3_i3 i => L0_4_3_3_i3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_12_s1 i => ∃ o, m' = .res_2_12_s1 o ∧ Operation_post_2_12_s1 i o
    | .req_2_6_3_i6 i => ∃ o, m' = .res_2_6_3_i6 o ∧ Operation_post_2_6_3_i6 i o
    | .req_2_6_3_s17 i => ∃ o, m' = .res_2_6_3_s17 o ∧ Operation_post_2_6_3_s17 i o
    | .req_4_3_1_2_2_s5 i => ∃ o, m' = .res_4_3_1_2_2_s5 o ∧ Operation_post_4_3_1_2_2_s5 i o
    | _ => m' = m

theorem trace_pre_Operation_2_12_s1 : ∀ i : L0_2_12_s1.Input, L0_2_12_s1.Spec.pre i → Operation_pre_2_12_s1 i := by
  intro i h
  exact h

theorem trace_post_Operation_2_12_s1 : ∀ (i : L0_2_12_s1.Input) (o : L0_2_12_s1.Output), L0_2_12_s1.Spec.pre i → Operation_post_2_12_s1 i o → L0_2_12_s1.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Operation_2_6_3_i6 : ∀ i : L0_2_6_3_i6.Input, L0_2_6_3_i6.Spec.pre i → Operation_pre_2_6_3_i6 i := by
  intros
  first
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; done)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; omega)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; decide)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; grind)
  | (unfold Operation_pre_2_6_3_i6 Operation_post_2_6_3_i6 at *; simp_all; done)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1])

theorem trace_post_Operation_2_6_3_i6 : ∀ (i : L0_2_6_3_i6.Input) (o : L0_2_6_3_i6.Output), L0_2_6_3_i6.Spec.pre i → Operation_post_2_6_3_i6 i o → L0_2_6_3_i6.Spec.post i o := by
  intros
  first
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; done)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; omega)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; decide)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; grind)
  | (unfold Operation_pre_2_6_3_i6 Operation_post_2_6_3_i6 at *; simp_all; done)
  | (simp_all [Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, L0_2_6_3_i6.Spec, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1])

theorem trace_pre_Operation_2_6_3_s17 : ∀ i : L0_2_6_3_s17.Input, L0_2_6_3_s17.Spec.pre i → Operation_pre_2_6_3_s17 i := by
  intros
  first
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; done)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; omega)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; decide)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; grind)
  | (unfold Operation_pre_2_6_3_s17 Operation_post_2_6_3_s17 at *; simp_all; done)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1])

theorem trace_post_Operation_2_6_3_s17 : ∀ (i : L0_2_6_3_s17.Input) (o : L0_2_6_3_s17.Output), L0_2_6_3_s17.Spec.pre i → Operation_post_2_6_3_s17 i o → L0_2_6_3_s17.Spec.post i o := by
  intros
  first
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; done)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; omega)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; decide)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1]; grind)
  | (unfold Operation_pre_2_6_3_s17 Operation_post_2_6_3_s17 at *; simp_all; done)
  | (simp_all [Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, L0_2_6_3_s17.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, Operation_pre_2_12_s1, Operation_post_2_12_s1])

theorem trace_pre_Operation_4_3_1_2_2_s5 : ∀ i : L0_4_3_1_2_2_s5.Input, L0_4_3_1_2_2_s5.Spec.pre i → Operation_pre_4_3_1_2_2_s5 i := by
  intros
  first
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; done)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; omega)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; decide)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; grind)
  | (unfold Operation_pre_4_3_1_2_2_s5 Operation_post_4_3_1_2_2_s5 at *; simp_all; done)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1])

theorem trace_post_Operation_4_3_1_2_2_s5 : ∀ (i : L0_4_3_1_2_2_s5.Input) (o : L0_4_3_1_2_2_s5.Output), L0_4_3_1_2_2_s5.Spec.pre i → Operation_post_4_3_1_2_2_s5 i o → L0_4_3_1_2_2_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; done)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; omega)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; decide)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1]; grind)
  | (unfold Operation_pre_4_3_1_2_2_s5 Operation_post_4_3_1_2_2_s5 at *; simp_all; done)
  | (simp_all [Operation_pre_4_3_1_2_2_s5, Operation_post_4_3_1_2_2_s5, L0_4_3_1_2_2_s5.Spec, Operation_pre_2_6_3_i6, Operation_post_2_6_3_i6, Operation_pre_2_6_3_s17, Operation_post_2_6_3_s17, Operation_pre_2_12_s1, Operation_post_2_12_s1])

-- ===== component Subsystem =====

def Subsystem_pre_2_10_i7 (i : L0_2_10_i7.Input) : Prop := i.subsystems.Nodup ∧
                  ∀ s ∈ i.subsystems, s.status = "active" ∨ s.status = "inactive"

def Subsystem_post_2_10_i7 (i : L0_2_10_i7.Input) (o : L0_2_10_i7.Output) : Prop := 
  o.subsystems = i.subsystems.filter (fun s => s.status = "active" ∨ s.status = "inactive")

def Subsystem_pre_3_2_5_s6 (i : L0_3_2_5_s6.Input) : Prop := i.subsystems.Nodup
def Subsystem_post_3_2_5_s6 (i : L0_3_2_5_s6.Input) (o : L0_3_2_5_s6.Output) : Prop := 
  o.selected.length ≤ i.subsystems.length ∧
  (∀ s ∈ o.selected, s ∈ i.subsystems) ∧
  (o.selected.Nodup ↔ o.selected.length = i.subsystems.length) ∧
  (o.selected = i.subsystems → o.selected.length = i.subsystems.length) ∧
  (o.selected ≠ i.subsystems → o.selected.length < i.subsystems.length)

def Subsystem_pre_3_5_4_1_i1 (i : L0_3_5_4_1_i1.Input) : Prop := i.subsystemOperational
def Subsystem_post_3_5_4_1_i1 (i : L0_3_5_4_1_i1.Input) (o : L0_3_5_4_1_i1.Output) : Prop := 
  o.subsystemOperational = i.subsystemOperational ∧
  o.powerSupplyLevel = i.powerSupplyLevel ∧
  o.temperature = i.temperature ∧
  o.performance = i.performance ∧
  o.commandResponse = i.commandResponse ∧
  (o.problemDetected = true ↔
   (i.powerSupplyLevel ≤ 50 ∨ i.temperature ≥ 80 ∨
    i.performance ≤ 70 ∨ ¬i.commandResponse))

def Subsystem_pre_3_5_4_i2 (i : L0_3_5_4_i2.Input) : Prop := 
  i.currentCapabilities ≥ 1 ∧ i.currentPerformance ≥ 1 ∧
  i.estimatedEffort ≥ 1 ∧ i.estimatedResources ≥ 1

def Subsystem_post_3_5_4_i2 (i : L0_3_5_4_i2.Input) (o : L0_3_5_4_i2.Output) : Prop := 
  o.upgradedCapabilities = i.currentCapabilities + 1 ∧
  o.upgradedPerformance = i.currentPerformance + 1 ∧
  (i.estimatedEffort = 0 → o.upgradedCapabilities = i.currentCapabilities ∧
   o.upgradedPerformance = i.currentPerformance)

def Subsystem_pre_3_5_9_s6 (i : L0_3_5_9_s6.Input) : Prop := True
def Subsystem_post_3_5_9_s6 (i : L0_3_5_9_s6.Input) (o : L0_3_5_9_s6.Output) : Prop := 
  o.subsystemA = i.subsystemA ∧
  o.subsystemB = i.subsystemB

def Subsystem_pre_4_2_4_1_i4 (i : L0_4_2_4_1_i4.Input) : Prop := i.exposureTimes.Nodup ∧ 0 < i.availableTime
def Subsystem_post_4_2_4_1_i4 (i : L0_4_2_4_1_i4.Input) (o : L0_4_2_4_1_i4.Output) : Prop := o.performance = (i.exposureTimes.sum / i.availableTime) * 100

/-- Component Subsystem: owns 2.10/I7, 3.2.5/S6, 3.5.4.1/I1, 3.5.4/I2, 3.5.9/S6, 4.2.4.1/I4. -/
def SubsystemContract : Contract CommandSysMsg CommandSysMsg where
  pre := fun m => match m with
    | .req_2_10_i7 i => Subsystem_pre_2_10_i7 i
    | .req_2_10_s4 i => L0_2_10_s4.Spec.pre i
    | .req_2_12_s1 i => L0_2_12_s1.Spec.pre i
    | .req_2_6_3_i6 i => L0_2_6_3_i6.Spec.pre i
    | .req_2_6_3_s17 i => L0_2_6_3_s17.Spec.pre i
    | .req_2_7_1_s6 i => L0_2_7_1_s6.Spec.pre i
    | .req_3_1_1_s1 i => L0_3_1_1_s1.Spec.pre i
    | .req_3_2_5_s6 i => Subsystem_pre_3_2_5_s6 i
    | .req_3_3_4_1_i1 i => L0_3_3_4_1_i1.Spec.pre i
    | .req_3_3_4_1_i3 i => L0_3_3_4_1_i3.Spec.pre i
    | .req_3_4_1_s8 i => L0_3_4_1_s8.Spec.pre i
    | .req_3_5_4_1_i1 i => Subsystem_pre_3_5_4_1_i1 i
    | .req_3_5_4_i2 i => Subsystem_pre_3_5_4_i2 i
    | .req_3_5_6_2_s3 i => L0_3_5_6_2_s3.Spec.pre i
    | .req_3_5_9_s6 i => Subsystem_pre_3_5_9_s6 i
    | .req_4_2_4_1_i4 i => Subsystem_pre_4_2_4_1_i4 i
    | .req_4_3_1_2_2_s5 i => L0_4_3_1_2_2_s5.Spec.pre i
    | .req_4_3_3_i3 i => L0_4_3_3_i3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_10_i7 i => ∃ o, m' = .res_2_10_i7 o ∧ Subsystem_post_2_10_i7 i o
    | .req_3_2_5_s6 i => ∃ o, m' = .res_3_2_5_s6 o ∧ Subsystem_post_3_2_5_s6 i o
    | .req_3_5_4_1_i1 i => ∃ o, m' = .res_3_5_4_1_i1 o ∧ Subsystem_post_3_5_4_1_i1 i o
    | .req_3_5_4_i2 i => ∃ o, m' = .res_3_5_4_i2 o ∧ Subsystem_post_3_5_4_i2 i o
    | .req_3_5_9_s6 i => ∃ o, m' = .res_3_5_9_s6 o ∧ Subsystem_post_3_5_9_s6 i o
    | .req_4_2_4_1_i4 i => ∃ o, m' = .res_4_2_4_1_i4 o ∧ Subsystem_post_4_2_4_1_i4 i o
    | _ => m' = m

theorem trace_pre_Subsystem_2_10_i7 : ∀ i : L0_2_10_i7.Input, L0_2_10_i7.Spec.pre i → Subsystem_pre_2_10_i7 i := by
  intros
  first
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_2_10_i7 Subsystem_post_2_10_i7 at *; simp_all; done)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_post_Subsystem_2_10_i7 : ∀ (i : L0_2_10_i7.Input) (o : L0_2_10_i7.Output), L0_2_10_i7.Spec.pre i → Subsystem_post_2_10_i7 i o → L0_2_10_i7.Spec.post i o := by
  intros
  first
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_2_10_i7 Subsystem_post_2_10_i7 at *; simp_all; done)
  | (simp_all [Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, L0_2_10_i7.Spec, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_pre_Subsystem_3_2_5_s6 : ∀ i : L0_3_2_5_s6.Input, L0_3_2_5_s6.Spec.pre i → Subsystem_pre_3_2_5_s6 i := by
  intros
  first
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_2_5_s6 Subsystem_post_3_2_5_s6 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_post_Subsystem_3_2_5_s6 : ∀ (i : L0_3_2_5_s6.Input) (o : L0_3_2_5_s6.Output), L0_3_2_5_s6.Spec.pre i → Subsystem_post_3_2_5_s6 i o → L0_3_2_5_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_2_5_s6 Subsystem_post_3_2_5_s6 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, L0_3_2_5_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_pre_Subsystem_3_5_4_1_i1 : ∀ i : L0_3_5_4_1_i1.Input, L0_3_5_4_1_i1.Spec.pre i → Subsystem_pre_3_5_4_1_i1 i := by
  intros
  first
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_5_4_1_i1 Subsystem_post_3_5_4_1_i1 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_post_Subsystem_3_5_4_1_i1 : ∀ (i : L0_3_5_4_1_i1.Input) (o : L0_3_5_4_1_i1.Output), L0_3_5_4_1_i1.Spec.pre i → Subsystem_post_3_5_4_1_i1 i o → L0_3_5_4_1_i1.Spec.post i o := by
  intros
  first
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_5_4_1_i1 Subsystem_post_3_5_4_1_i1 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, L0_3_5_4_1_i1.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_pre_Subsystem_3_5_4_i2 : ∀ i : L0_3_5_4_i2.Input, L0_3_5_4_i2.Spec.pre i → Subsystem_pre_3_5_4_i2 i := by
  intros
  first
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_5_4_i2 Subsystem_post_3_5_4_i2 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_post_Subsystem_3_5_4_i2 : ∀ (i : L0_3_5_4_i2.Input) (o : L0_3_5_4_i2.Output), L0_3_5_4_i2.Spec.pre i → Subsystem_post_3_5_4_i2 i o → L0_3_5_4_i2.Spec.post i o := by
  intros
  first
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_5_4_i2 Subsystem_post_3_5_4_i2 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, L0_3_5_4_i2.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_pre_Subsystem_3_5_9_s6 : ∀ i : L0_3_5_9_s6.Input, L0_3_5_9_s6.Spec.pre i → Subsystem_pre_3_5_9_s6 i := by
  intros
  first
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_5_9_s6 Subsystem_post_3_5_9_s6 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_post_Subsystem_3_5_9_s6 : ∀ (i : L0_3_5_9_s6.Input) (o : L0_3_5_9_s6.Output), L0_3_5_9_s6.Spec.pre i → Subsystem_post_3_5_9_s6 i o → L0_3_5_9_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; done)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; omega)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; decide)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4]; grind)
  | (unfold Subsystem_pre_3_5_9_s6 Subsystem_post_3_5_9_s6 at *; simp_all; done)
  | (simp_all [Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6, L0_3_5_9_s6.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4])

theorem trace_pre_Subsystem_4_2_4_1_i4 : ∀ i : L0_4_2_4_1_i4.Input, L0_4_2_4_1_i4.Spec.pre i → Subsystem_pre_4_2_4_1_i4 i := by
  intros
  first
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; done)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; omega)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; decide)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; grind)
  | (unfold Subsystem_pre_4_2_4_1_i4 Subsystem_post_4_2_4_1_i4 at *; simp_all; done)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6])

theorem trace_post_Subsystem_4_2_4_1_i4 : ∀ (i : L0_4_2_4_1_i4.Input) (o : L0_4_2_4_1_i4.Output), L0_4_2_4_1_i4.Spec.pre i → Subsystem_post_4_2_4_1_i4 i o → L0_4_2_4_1_i4.Spec.post i o := by
  intros
  first
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; done)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; omega)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; decide)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6]; grind)
  | (unfold Subsystem_pre_4_2_4_1_i4 Subsystem_post_4_2_4_1_i4 at *; simp_all; done)
  | (simp_all [Subsystem_pre_4_2_4_1_i4, Subsystem_post_4_2_4_1_i4, L0_4_2_4_1_i4.Spec, Subsystem_pre_2_10_i7, Subsystem_post_2_10_i7, Subsystem_pre_3_2_5_s6, Subsystem_post_3_2_5_s6, Subsystem_pre_3_5_4_1_i1, Subsystem_post_3_5_4_1_i1, Subsystem_pre_3_5_4_i2, Subsystem_post_3_5_4_i2, Subsystem_pre_3_5_9_s6, Subsystem_post_3_5_9_s6])

theorem po1_MaxUser_Command : Contract.Compatible MaxUserContract CommandContract := by
  intro m m' hpre hpost
  cases m with
  | req_2_10_i7 i => cases hpost; exact hpre
  | res_2_10_i7 o => cases hpost; exact trivial
  | req_2_10_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_10_s4 o => cases hpost; exact trivial
  | req_2_12_s1 i => cases hpost; exact hpre
  | res_2_12_s1 o => cases hpost; exact trivial
  | req_2_6_3_i6 i => cases hpost; exact hpre
  | res_2_6_3_i6 o => cases hpost; exact trivial
  | req_2_6_3_s17 i => cases hpost; exact hpre
  | res_2_6_3_s17 o => cases hpost; exact trivial
  | req_2_7_1_s6 i => cases hpost; exact trace_pre_Command_2_7_1_s6 i hpre
  | res_2_7_1_s6 o => cases hpost; exact trivial
  | req_3_1_1_s1 i => cases hpost; exact trace_pre_Command_3_1_1_s1 i hpre
  | res_3_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_4_1_i1 i => cases hpost; exact trace_pre_Command_3_3_4_1_i1 i hpre
  | res_3_3_4_1_i1 o => cases hpost; exact trivial
  | req_3_3_4_1_i3 i => cases hpost; exact trace_pre_Command_3_3_4_1_i3 i hpre
  | res_3_3_4_1_i3 o => cases hpost; exact trivial
  | req_3_4_1_s8 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_1_s8 o => cases hpost; exact trivial
  | req_3_5_4_1_i1 i => cases hpost; exact hpre
  | res_3_5_4_1_i1 o => cases hpost; exact trivial
  | req_3_5_4_i2 i => cases hpost; exact hpre
  | res_3_5_4_i2 o => cases hpost; exact trivial
  | req_3_5_6_2_s3 i => cases hpost; exact trace_pre_Command_3_5_6_2_s3 i hpre
  | res_3_5_6_2_s3 o => cases hpost; exact trivial
  | req_3_5_9_s6 i => cases hpost; exact hpre
  | res_3_5_9_s6 o => cases hpost; exact trivial
  | req_4_2_4_1_i4 i => cases hpost; exact hpre
  | res_4_2_4_1_i4 o => cases hpost; exact trivial
  | req_4_3_1_2_2_s5 i => cases hpost; exact hpre
  | res_4_3_1_2_2_s5 o => cases hpost; exact trivial
  | req_4_3_3_i3 i => cases hpost; exact trace_pre_Command_4_3_3_i3 i hpre
  | res_4_3_3_i3 o => cases hpost; exact trivial

theorem po1_Command_Operation : Contract.Compatible CommandContract OperationContract := by
  intro m m' hpre hpost
  cases m with
  | req_2_10_i7 i => cases hpost; exact hpre
  | res_2_10_i7 o => cases hpost; exact trivial
  | req_2_10_s4 i => cases hpost; exact hpre
  | res_2_10_s4 o => cases hpost; exact trivial
  | req_2_12_s1 i => cases hpost; exact trace_pre_Operation_2_12_s1 i hpre
  | res_2_12_s1 o => cases hpost; exact trivial
  | req_2_6_3_i6 i => cases hpost; exact trace_pre_Operation_2_6_3_i6 i hpre
  | res_2_6_3_i6 o => cases hpost; exact trivial
  | req_2_6_3_s17 i => cases hpost; exact trace_pre_Operation_2_6_3_s17 i hpre
  | res_2_6_3_s17 o => cases hpost; exact trivial
  | req_2_7_1_s6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_7_1_s6 o => cases hpost; exact trivial
  | req_3_1_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_4_1_i1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_4_1_i1 o => cases hpost; exact trivial
  | req_3_3_4_1_i3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_4_1_i3 o => cases hpost; exact trivial
  | req_3_4_1_s8 i => cases hpost; exact hpre
  | res_3_4_1_s8 o => cases hpost; exact trivial
  | req_3_5_4_1_i1 i => cases hpost; exact hpre
  | res_3_5_4_1_i1 o => cases hpost; exact trivial
  | req_3_5_4_i2 i => cases hpost; exact hpre
  | res_3_5_4_i2 o => cases hpost; exact trivial
  | req_3_5_6_2_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_5_6_2_s3 o => cases hpost; exact trivial
  | req_3_5_9_s6 i => cases hpost; exact hpre
  | res_3_5_9_s6 o => cases hpost; exact trivial
  | req_4_2_4_1_i4 i => cases hpost; exact hpre
  | res_4_2_4_1_i4 o => cases hpost; exact trivial
  | req_4_3_1_2_2_s5 i => cases hpost; exact trace_pre_Operation_4_3_1_2_2_s5 i hpre
  | res_4_3_1_2_2_s5 o => cases hpost; exact trivial
  | req_4_3_3_i3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_3_3_i3 o => cases hpost; exact trivial

theorem po1_Operation_Subsystem : Contract.Compatible OperationContract SubsystemContract := by
  intro m m' hpre hpost
  cases m with
  | req_2_10_i7 i => cases hpost; exact trace_pre_Subsystem_2_10_i7 i hpre
  | res_2_10_i7 o => cases hpost; exact trivial
  | req_2_10_s4 i => cases hpost; exact hpre
  | res_2_10_s4 o => cases hpost; exact trivial
  | req_2_12_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_12_s1 o => cases hpost; exact trivial
  | req_2_6_3_i6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_6_3_i6 o => cases hpost; exact trivial
  | req_2_6_3_s17 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_6_3_s17 o => cases hpost; exact trivial
  | req_2_7_1_s6 i => cases hpost; exact hpre
  | res_2_7_1_s6 o => cases hpost; exact trivial
  | req_3_1_1_s1 i => cases hpost; exact hpre
  | res_3_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact trace_pre_Subsystem_3_2_5_s6 i hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_4_1_i1 i => cases hpost; exact hpre
  | res_3_3_4_1_i1 o => cases hpost; exact trivial
  | req_3_3_4_1_i3 i => cases hpost; exact hpre
  | res_3_3_4_1_i3 o => cases hpost; exact trivial
  | req_3_4_1_s8 i => cases hpost; exact hpre
  | res_3_4_1_s8 o => cases hpost; exact trivial
  | req_3_5_4_1_i1 i => cases hpost; exact trace_pre_Subsystem_3_5_4_1_i1 i hpre
  | res_3_5_4_1_i1 o => cases hpost; exact trivial
  | req_3_5_4_i2 i => cases hpost; exact trace_pre_Subsystem_3_5_4_i2 i hpre
  | res_3_5_4_i2 o => cases hpost; exact trivial
  | req_3_5_6_2_s3 i => cases hpost; exact hpre
  | res_3_5_6_2_s3 o => cases hpost; exact trivial
  | req_3_5_9_s6 i => cases hpost; exact trace_pre_Subsystem_3_5_9_s6 i hpre
  | res_3_5_9_s6 o => cases hpost; exact trivial
  | req_4_2_4_1_i4 i => cases hpost; exact trace_pre_Subsystem_4_2_4_1_i4 i hpre
  | res_4_2_4_1_i4 o => cases hpost; exact trivial
  | req_4_3_1_2_2_s5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_3_1_2_2_s5 o => cases hpost; exact trivial
  | req_4_3_3_i3 i => cases hpost; exact hpre
  | res_4_3_3_i3 o => cases hpost; exact trivial

theorem po2_CommandSys : Contract.Refines ((((MaxUserContract).seq CommandContract).seq OperationContract).seq SubsystemContract) CommandSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_2_10_i7 i => exact h
    | res_2_10_i7 o => cases h
    | req_2_10_s4 i => exact trace_pre_MaxUser_2_10_s4 i h
    | res_2_10_s4 o => cases h
    | req_2_12_s1 i => exact h
    | res_2_12_s1 o => cases h
    | req_2_6_3_i6 i => exact h
    | res_2_6_3_i6 o => cases h
    | req_2_6_3_s17 i => exact h
    | res_2_6_3_s17 o => cases h
    | req_2_7_1_s6 i => exact h
    | res_2_7_1_s6 o => cases h
    | req_3_1_1_s1 i => exact h
    | res_3_1_1_s1 o => cases h
    | req_3_2_5_s6 i => exact h
    | res_3_2_5_s6 o => cases h
    | req_3_3_4_1_i1 i => exact h
    | res_3_3_4_1_i1 o => cases h
    | req_3_3_4_1_i3 i => exact h
    | res_3_3_4_1_i3 o => cases h
    | req_3_4_1_s8 i => exact trace_pre_MaxUser_3_4_1_s8 i h
    | res_3_4_1_s8 o => cases h
    | req_3_5_4_1_i1 i => exact h
    | res_3_5_4_1_i1 o => cases h
    | req_3_5_4_i2 i => exact h
    | res_3_5_4_i2 o => cases h
    | req_3_5_6_2_s3 i => exact h
    | res_3_5_6_2_s3 o => cases h
    | req_3_5_9_s6 i => exact h
    | res_3_5_9_s6 o => cases h
    | req_4_2_4_1_i4 i => exact h
    | res_4_2_4_1_i4 o => cases h
    | req_4_3_1_2_2_s5 i => exact h
    | res_4_3_1_2_2_s5 o => cases h
    | req_4_3_3_i3 i => exact h
    | res_4_3_3_i3 o => cases h
  · intro m z hpre h
    obtain ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩ := h
    cases m with
    | req_2_10_i7 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Subsystem_2_10_i7 i o hpre h4⟩
    | res_2_10_i7 o => cases hpre
    | req_2_10_s4 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_MaxUser_2_10_s4 i o hpre h1⟩
    | res_2_10_s4 o => cases hpre
    | req_2_12_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Operation_2_12_s1 i o hpre h3⟩
    | res_2_12_s1 o => cases hpre
    | req_2_6_3_i6 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Operation_2_6_3_i6 i o hpre h3⟩
    | res_2_6_3_i6 o => cases hpre
    | req_2_6_3_s17 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Operation_2_6_3_s17 i o hpre h3⟩
    | res_2_6_3_s17 o => cases hpre
    | req_2_7_1_s6 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Command_2_7_1_s6 i o hpre h2⟩
    | res_2_7_1_s6 o => cases hpre
    | req_3_1_1_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Command_3_1_1_s1 i o hpre h2⟩
    | res_3_1_1_s1 o => cases hpre
    | req_3_2_5_s6 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Subsystem_3_2_5_s6 i o hpre h4⟩
    | res_3_2_5_s6 o => cases hpre
    | req_3_3_4_1_i1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Command_3_3_4_1_i1 i o hpre h2⟩
    | res_3_3_4_1_i1 o => cases hpre
    | req_3_3_4_1_i3 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Command_3_3_4_1_i3 i o hpre h2⟩
    | res_3_3_4_1_i3 o => cases hpre
    | req_3_4_1_s8 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_MaxUser_3_4_1_s8 i o hpre h1⟩
    | res_3_4_1_s8 o => cases hpre
    | req_3_5_4_1_i1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Subsystem_3_5_4_1_i1 i o hpre h4⟩
    | res_3_5_4_1_i1 o => cases hpre
    | req_3_5_4_i2 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Subsystem_3_5_4_i2 i o hpre h4⟩
    | res_3_5_4_i2 o => cases hpre
    | req_3_5_6_2_s3 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Command_3_5_6_2_s3 i o hpre h2⟩
    | res_3_5_6_2_s3 o => cases hpre
    | req_3_5_9_s6 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Subsystem_3_5_9_s6 i o hpre h4⟩
    | res_3_5_9_s6 o => cases hpre
    | req_4_2_4_1_i4 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Subsystem_4_2_4_1_i4 i o hpre h4⟩
    | res_4_2_4_1_i4 o => cases hpre
    | req_4_3_1_2_2_s5 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Operation_4_3_1_2_2_s5 i o hpre h3⟩
    | res_4_3_1_2_2_s5 o => cases hpre
    | req_4_3_3_i3 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Command_4_3_3_i3 i o hpre h2⟩
    | res_4_3_3_i3 o => cases hpre

theorem system_sound_CommandSys {f1 : CommandSysMsg → CommandSysMsg} {f2 : CommandSysMsg → CommandSysMsg} {f3 : CommandSysMsg → CommandSysMsg} {f4 : CommandSysMsg → CommandSysMsg}
    (h1 : MaxUserContract.Satisfies f1)
    (h2 : CommandContract.Satisfies f2)
    (h3 : OperationContract.Satisfies f3)
    (h4 : SubsystemContract.Satisfies f4) :
    CommandSysSystemSpec.Satisfies (f4 ∘ (f3 ∘ (f2 ∘ f1))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq po1_MaxUser_Command po1_Command_Operation) po1_Operation_Subsystem) po2_CommandSys (Contract.seq_sound (Contract.compat_seq po1_MaxUser_Command po1_Command_Operation) (Contract.seq_sound po1_MaxUser_Command h1 h2) h3) h4
