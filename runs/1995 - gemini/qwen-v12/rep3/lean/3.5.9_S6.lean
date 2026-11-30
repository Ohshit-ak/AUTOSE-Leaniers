import ContractForge
open ContractForge

-- 3.5.9/S6: The software must be strictly modular, i.e. the functionality of a subsystem should correspond to that which belongs to that subsystem and only to that, so that software for different subsystems can be installed and maintained independently of all the rest.This is needed in particular for multi-instrument operation, for example, as instruments share the same subsystems on the telescope.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  instrumentId : Nat
  subsystem : String
  deriving DecidableEq, Repr

structure Output where
  instrumentId : Nat
  subsystem : String
  functionality : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.instrumentId = i.instrumentId ∧
                     o.subsystem = i.subsystem ∧
                     (o.functionality = "Modular" ↔
                      (i.subsystem = "TelescopeControl" → o.functionality = "Control telescope movements") ∧
                      (i.subsystem = "TelescopeSensors" → o.functionality = "Collect sensor data") ∧
                      (i.subsystem = "TelescopeCommunication" → o.functionality = "Handle communication")) ∧
                     (o.functionality = "Collect sensor data" → i.subsystem ≠ "TelescopeControl")

example : Spec.pre { instrumentId := 1, subsystem := "TelescopeControl" } ∧ Spec.post { instrumentId := 1, subsystem := "TelescopeControl" } { instrumentId := 1, subsystem := "TelescopeControl", functionality := "" } := by
  unfold Spec; decide
