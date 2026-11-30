import ContractForge
open ContractForge

-- 4.2.4.1/I6: Logging System logging information should include all important events, properly timestamped and indexed. The goal is to be able to recreate the steps in a observation from the system logs.
-- compiles: True · rejects_bad_example: None · checked: True

structure LogEntry where
  timestamp : Nat  -- Unix timestamp in seconds
  event     : String
  deriving DecidableEq, Repr

structure Input where
  logs : List LogEntry
  deriving DecidableEq, Repr

structure Output where
  entries : List LogEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.logs.Nodup ∧ i.logs.all (fun e => e.timestamp ≠ 0 ∧ e.event ≠ "")
  post := fun i o => o.entries = i.logs.filter (fun e => e.timestamp ≠ 0 ∧ e.event ≠ "")

example : Spec.pre { logs := [{ timestamp := 1623456789, event := "login" },
                               { timestamp := 1623456790, event := "logout" }] } ∧
          Spec.post { logs := [{ timestamp := 1623456789, event := "login" },
                                { timestamp := 1623456790, event := "logout" }] }
                    { entries := [{ timestamp := 1623456789, event := "login" },
                                  { timestamp := 1623456790, event := "logout" }] } := by
  unfold Spec; decide
