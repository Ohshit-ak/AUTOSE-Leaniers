import ContractForge
open ContractForge

-- 3.1.9.1/S1: The THEMAS system shall provide the supervisor a mechanism to change the temperature setting of any of the thermostats in the system.
-- compiles: True · rejects_bad_example: None · checked: False

structure Thermostat where
  id : Nat
  temperature : Nat
  deriving DecidableEq, Repr

structure Input where
  thermostats : List Thermostat
  thermostatId : Nat
  newTemperature : Nat
  deriving DecidableEq, Repr

structure Output where
  thermostats : List Thermostat
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.thermostatId < i.thermostats.length
  post := fun i o => o.succeeded = true ↔
    ∃ t ∈ i.thermostats, t.id = i.thermostatId ∧
    o.thermostats.count t = i.thermostats.count t ∧
    (o.thermostats.filter (fun t' => t'.id = i.thermostatId)).map (fun t' => t'.temperature) = [i.newTemperature]

example : Spec.pre { thermostats := [{ id := 1, temperature := 20 }, { id := 2, temperature := 22 }], thermostatId := 1, newTemperature := 21 } ∧ Spec.post { thermostats := [{ id := 1, temperature := 20 }, { id := 2, temperature := 22 }], thermostatId := 1, newTemperature := 21 } { thermostats := [{ id := 1, temperature := 21 }, { id := 2, temperature := 22 }], succeeded := false } := by
  unfold Spec; decide
