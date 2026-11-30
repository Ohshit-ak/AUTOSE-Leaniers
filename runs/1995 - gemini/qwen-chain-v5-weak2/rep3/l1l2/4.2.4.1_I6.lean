import ContractForge
open ContractForge

-- 4.2.4.1/I6: Logging System logging information should include all important events, properly timestamped and indexed. The goal is to be able to recreate the steps in a observation from the system logs.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { entries := x.logs.filter (fun e => e.timestamp ≠ 0 ∧ e.event ≠ "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
