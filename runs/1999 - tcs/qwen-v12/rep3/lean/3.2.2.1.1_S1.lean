import ContractForge
open ContractForge

-- 3.2.2.1.1/S1: The TCS shall allow the operator to control an AV using the LOS as well as SATCOM data links. [SSS124] The TCS shall provide the necessary system capabilities required for AV flight control BLOS via uplink command to two MAE air vehicles. [SSS125] The TCS shall support operation of the AV via all flight modes, to include manual controls. [SSS126102] The TCS shall provide the capability to implement an emergency action plan, if supported by the AV, to control the AV during equipment failures. [SSS539] The TCS shall provide interactive displays necessary to command the flight of an AV. [SSS127]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mode : String
  action : String
  emergency : Bool
  deriving DecidableEq, Repr

structure Output where
  control : String
  status : String
  deriving DecidableEq, Repr

-- IMPL: TCS uses LOS and SATCOM data links for AV control.
def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["manual", "auto", "emergency"] ∧
                   (i.mode = "emergency" → i.emergency = true)
  post := fun i o => o.control = "LOS" ∨ o.control = "SATCOM" ∧
                     (i.mode = "manual" → o.status = "manual control applied") ∧
                     (i.mode = "auto" → o.status = "auto mode active") ∧
                     (i.mode = "emergency" → o.status = "emergency action plan initiated")

example : Spec.pre { mode := "manual", action := "", emergency := false } ∧
          Spec.post { mode := "manual", action := "", emergency := false }
                    { control := "LOS", status := "manual control applied" } := by
  unfold Spec; decide
