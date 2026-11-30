import ContractForge
open ContractForge

-- 4.2.4.1/I6: Logging System logging information should include all important events, properly timestamped and indexed. The goal is to be able to recreate the steps in a observation from the system logs.

-- L0 spec

structure LogEntry where
  event : String
  timestamp : Nat
  index : Nat
  deriving DecidableEq, Repr

structure Input where
  logs : List LogEntry
  deriving DecidableEq, Repr

structure Output where
  events : List String
  timestamps : List Nat
  indices : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.logs.Nodup
  post := fun i o => 
    o.events = i.logs.map (fun le => le.event) ∧
    o.timestamps = i.logs.map (fun le => le.timestamp) ∧
    o.indices = i.logs.map (fun le => le.index) ∧
    o.events.length = o.timestamps.length ∧
    o.timestamps.length = o.indices.length ∧
    o.events.length = i.logs.length

example : Spec.pre { logs := [{ event := "Login", timestamp := 123456, index := 1 },
                               { event := "Action", timestamp := 123457, index := 2 }] } ∧
          Spec.post { logs := [{ event := "Login", timestamp := 123456, index := 1 },
                                { event := "Action", timestamp := 123457, index := 2 }] }
                    { events := ["Login", "Action"], timestamps := [123456, 123457], indices := [1, 2] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  events : List String
  timestamps : List Nat
  indices : List Nat
  deriving DecidableEq, Repr

def ExtractEventsContract : Contract Input Mid where
  pre  := fun i => i.logs.Nodup
  post := fun i m => 
    m.events = i.logs.map (fun le => le.event) ∧
    m.timestamps = i.logs.map (fun le => le.timestamp) ∧
    m.indices = i.logs.map (fun le => le.index) ∧
    m.events.length = m.timestamps.length ∧
    m.timestamps.length = m.indices.length

def FormatOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => 
    o.events = m.events ∧
    o.timestamps = m.timestamps ∧
    o.indices = m.indices ∧
    o.events.length = o.timestamps.length ∧
    o.timestamps.length = o.indices.length ∧
    o.events.length = m.events.length

theorem po1 : Contract.Compatible ExtractEventsContract FormatOutputContract := by
  discharge_po1 [ExtractEventsContract, FormatOutputContract, Spec]

theorem po2 : Contract.Refines (ExtractEventsContract.seq FormatOutputContract) Spec := by
  discharge_po2 [ExtractEventsContract, FormatOutputContract, Spec]

-- L2 ExtractEventsContract (success=True)

def ExtractEventsContractImpl (x : Input) : Mid :=
  { events := x.logs.map (fun le => le.event),
    timestamps := x.logs.map (fun le => le.timestamp),
    indices := x.logs.map (fun le => le.index) }

theorem ExtractEventsContractImpl_ok : ExtractEventsContract.Satisfies ExtractEventsContractImpl := by
  discharge_po3 [ExtractEventsContract, ExtractEventsContractImpl]

-- L2 FormatOutputContract (success=False)

def FormatOutputContractImpl (x : Mid) : Output :=
  { events := x.events,
    timestamps := x.timestamps,
    indices := x.indices }
