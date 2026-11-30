import ContractForge
open ContractForge

-- 3.8.1/S1: Using risk assessment procedures defined in DoD 5200.28(D), a risk index and the minimum security requirements for TCS shall be determined. [SSS363] The inputs to this procedure are the clearance or authorization of the TCS users and the sensitivities of the data that the TCS processes, stores or transfers.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  clearance : String
  sensitivities : List String
  deriving DecidableEq, Repr

structure Output where
  riskIndex : Nat
  securityRequirements : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.clearance ≠ "" ∧ i.sensitivities.Nodup
  post := fun i o => (o.riskIndex = 1 ↔ i.clearance = "Top Secret" ∧ i.sensitivities.all (· = "Top Secret")) ∧
                     (o.riskIndex = 2 ↔ (i.clearance = "Secret" ∨ i.clearance = "Confidential") ∧
                      i.sensitivities.any (· = "Top Secret")) ∧
                     (o.riskIndex = 3 ↔ (i.clearance = "Secret" ∨ i.clearance = "Confidential") ∧
                      i.sensitivities.any (· = "Secret" ∨ · = "Confidential")) ∧
                     (o.securityRequirements.length = 1 ↔ o.riskIndex = 1) ∧
                     (o.securityRequirements.length = 2 ↔ o.riskIndex = 2) ∧
                     (o.securityRequirements.length = 3 ↔ o.riskIndex = 3)

example : Spec.pre { clearance := "Top Secret", sensitivities := ["Top Secret"] } ∧
          Spec.post { clearance := "Top Secret", sensitivities := ["Top Secret"] }
                    { riskIndex := 1, securityRequirements := ["Requirement A"] } := by
  unfold Spec; decide
