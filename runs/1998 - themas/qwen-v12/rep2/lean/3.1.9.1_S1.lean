import ContractForge
open ContractForge

-- 3.1.9.1/S1: The THEMAS system shall provide the supervisor a mechanism to change the temperature setting of any of the thermostats in the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  thermostatId : Nat
  newSetting   : Nat
  deriving DecidableEq, Repr

structure Output where
  success      : Bool
  newSetting   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.thermostatId < 1000 ∧ 0 < i.newSetting ∧ i.newSetting < 100
  post := fun i o => (o.success = true ↔
    0 < i.newSetting ∧ i.newSetting < 100) ∧
    (o.success = false → o.newSetting = i.newSetting) ∧
    o.newSetting = if o.success then i.newSetting else o.newSetting

example : Spec.pre { thermostatId := 123, newSetting := 75 } ∧
          Spec.post { thermostatId := 123, newSetting := 75 }
                    { success := true, newSetting := 75 } := by
  unfold Spec; decide
