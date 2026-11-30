import ContractForge
open ContractForge

-- 3.3.4.1/I1: Local coordination and synchronization needs within a subsystem (for example, coordination of active support system for primary mirror, bi-directional traffic of commands/replies). This layer could be considered as internal to a given subsystem or instrument, but as more than one subsystem might need it, one should aim for a unique solution at the hardware and software level.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  command : String
  status  : Bool
  deriving DecidableEq, Repr

structure Output where
  reply   : String
  status  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ "" ∧ i.status = true
  post := fun i o => o.status = true ↔
                     (i.command = "SYNC" → o.reply = "OK") ∧
                     (i.command = "SYNC" ∧ i.status = false → o.reply = "ERROR")

example : Spec.pre { command := "SYNC", status := true } ∧ Spec.post { command := "SYNC", status := true } { reply := "OK", status := true } := by
  unfold Spec; decide
