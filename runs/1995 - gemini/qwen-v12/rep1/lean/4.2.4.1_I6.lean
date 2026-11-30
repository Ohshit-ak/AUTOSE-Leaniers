import ContractForge
open ContractForge

-- 4.2.4.1/I6: Logging System logging information should include all important events, properly timestamped and indexed. The goal is to be able to recreate the steps in a observation from the system logs.
-- compiles: True · rejects_bad_example: None · checked: False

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
    List.Pairwise (fun a b => a ≤ b) o.timestamps

example : Spec.pre { logs := [{ event := "Start", timestamp := 1, index := 0 },
                               { event := "Step1", timestamp := 2, index := 1 },
                               { event := "Step2", timestamp := 3, index := 2 }] } ∧
          Spec.post { logs := [{ event := "Start", timestamp := 1, index := 0 },
                                { event := "Step1", timestamp := 2, index := 1 },
                                { event := "Step2", timestamp := 3, index := 2 }] }
                    { events := ["Start", "Step1", "Step2"], timestamps := [1, 2, 3], indices := [0, 1, 2] } := by
  unfold Spec; decide
