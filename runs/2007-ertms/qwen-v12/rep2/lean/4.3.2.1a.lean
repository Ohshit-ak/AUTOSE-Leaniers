import ContractForge
open ContractForge

-- 4.3.2.1a: Based on all relevant data, the ETCS shall calculate an emergency braking curve and a service braking curve
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  speedProfile : List Nat
  emergencyBrakeThreshold : Nat
  serviceBrakeThreshold : Nat
  deriving DecidableEq, Repr

structure Output where
  emergencyBrakingCurve : List Nat
  serviceBrakingCurve : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.speedProfile.Nodup ∧
                 0 < i.emergencyBrakeThreshold ∧
                 0 < i.serviceBrakeThreshold
  post := fun i o => o.emergencyBrakingCurve.length = i.speedProfile.length ∧
                     o.serviceBrakingCurve.length = i.speedProfile.length ∧
                     ∀ j ∈ i.speedProfile, o.emergencyBrakingCurve[j] ≤ i.emergencyBrakeThreshold ∧
                     ∀ j ∈ i.speedProfile, o.serviceBrakingCurve[j] ≤ i.serviceBrakeThreshold

example : Spec.pre { speedProfile := [50, 40, 30], emergencyBrakeThreshold := 60, serviceBrakeThreshold := 55 } ∧
          Spec.post { speedProfile := [50, 40, 30], emergencyBrakeThreshold := 60, serviceBrakeThreshold := 55 }
                    { emergencyBrakingCurve := [60, 60, 60], serviceBrakingCurve := [55, 55, 55] } := by
  unfold Spec; decide
