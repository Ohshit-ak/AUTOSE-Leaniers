import ContractForge
open ContractForge

-- 3.5.4.1/I1: Monitor level Each subsystem should have a background task running whenever that subsystem is operational, performing such tasks as checking power supply levels, temperatures, performance, correct responses to commands. The OCS is to be notified of any detected problems.
-- compiles: True · rejects_bad_example: False · checked: False

structure Subsystem where
  name : String
  operational : Bool
  powerSupplyLevelCheck : Bool
  temperatureCheck : Bool
  performanceCheck : Bool
  commandResponseCheck : Bool
  deriving DecidableEq, Repr

structure Problem where
  subsystem : Subsystem
  issue : String
  deriving DecidableEq, Repr

structure Input where
  subsystems : List Subsystem
  deriving DecidableEq, Repr

structure Output where
  problems : List Problem
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystems.all (fun s => s.operational → True)
  post := fun i o => o.problems.length ≤ i.subsystems.length ∧
                     (∀ p ∈ o.problems, p.subsystem.operational = true ∧
                      p.issue ≠ "") ∧
                     (o.problems.length = 0 ↔
                      ∀ s ∈ i.subsystems, s.operational → s.name = "" ∨
                      (s.name ≠ "" →
                       (s.powerSupplyLevelCheck = true ∨ s.temperatureCheck = true ∨
                        s.performanceCheck = true ∨ s.commandResponseCheck = true)))

-- Helper definitions
def powerSupplyLevelCheck (s : Subsystem) : Bool := s.operational
def temperatureCheck (s : Subsystem) : Bool := s.operational
def performanceCheck (s : Subsystem) : Bool := s.operational
def commandResponseCheck (s : Subsystem) : Bool := s.operational

example : Spec.pre { subsystems := [{ name := "sub1", operational := true, powerSupplyLevelCheck := true, temperatureCheck := true, performanceCheck := true, commandResponseCheck := true }, { name := "sub2", operational := false, powerSupplyLevelCheck := false, temperatureCheck := false, performanceCheck := false, commandResponseCheck := false }] } ∧ Spec.post { subsystems := [{ name := "sub1", operational := true, powerSupplyLevelCheck := true, temperatureCheck := true, performanceCheck := true, commandResponseCheck := true }, { name := "sub2", operational := false, powerSupplyLevelCheck := false, temperatureCheck := false, performanceCheck := false, commandResponseCheck := false }] } { problems := [] } := by
  unfold Spec; decide
