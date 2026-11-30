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
  post := fun i o => 
    (o.riskIndex = 1 ↔ i.sensitivities.length ≤ 1) ∧
    (o.riskIndex = 2 ↔ i.sensitivities.length ≤ 3) ∧
    (o.riskIndex = 3 ↔ i.sensitivities.length ≤ 5) ∧
    (o.riskIndex = 4 ↔ i.sensitivities.length ≤ 7) ∧
    (o.riskIndex = 5 ↔ i.sensitivities.length > 7) ∧
    (o.securityRequirements = [] ↔ o.riskIndex = 1) ∧
    (o.securityRequirements.length = 1 ↔ o.riskIndex = 2) ∧
    (o.securityRequirements.length = 2 ↔ o.riskIndex = 3) ∧
    (o.securityRequirements.length = 3 ↔ o.riskIndex = 4) ∧
    (o.securityRequirements.length = 4 ↔ o.riskIndex = 5)

example : Spec.pre { clearance := "Top Secret", sensitivities := ["Confidential", "Secret"] } ∧
          Spec.post { clearance := "Top Secret", sensitivities := ["Confidential", "Secret"] }
                    { riskIndex := 3, securityRequirements := ["Requirement A", "Requirement B"] } := by
  unfold Spec; decide
