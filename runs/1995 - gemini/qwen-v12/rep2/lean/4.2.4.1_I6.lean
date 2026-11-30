import ContractForge
open ContractForge

-- 4.2.4.1/I6: Logging System logging information should include all important events, properly timestamped and indexed. The goal is to be able to recreate the steps in a observation from the system logs.
-- compiles: True · rejects_bad_example: True · checked: True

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
