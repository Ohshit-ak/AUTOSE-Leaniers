import ContractForge
open ContractForge

-- 5.7.9/S1: The "Subscriber Identity Module" (SIM card) shall be physically integrated with the radio set and shall not be able to be removed except by maintenance staff.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  simIntegrated : Bool
  deriving DecidableEq, Repr

structure Output where
  simIntegrated : Bool
  deriving DecidableEq, Repr

def isMaintenanceStaff (staff : String) : Bool := 
  staff = "maintenance staff"

def Spec : Contract Input Output where
  pre  := fun i => i.simIntegrated = true
  post := fun i o => o.simIntegrated = true ∧
                     (o.simIntegrated = false ↔
                      i.simIntegrated = false ∧
                      isMaintenanceStaff "maintenance staff")

example : Spec.pre { simIntegrated := true } ∧
          Spec.post { simIntegrated := true } { simIntegrated := true } := by
  unfold Spec; decide
