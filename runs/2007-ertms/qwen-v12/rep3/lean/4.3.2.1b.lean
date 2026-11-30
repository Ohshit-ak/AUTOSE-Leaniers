import ContractForge
open ContractForge

-- 4.3.2.1b: Based on all relevant data, the ETCS shall calculate an emergency braking curve and a service braking curve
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
  post := fun i o => (o.emergencyBrakingCurve.length = i.speedProfile.length ∧
                      o.serviceBrakingCurve.length = i.speedProfile.length) ∧
                     (∀ j ∈ i.speedProfile, j ≤ i.emergencyBrakeThreshold →
                      o.emergencyBrakingCurve[j] = 1) ∧
                     (∀ j ∈ i.speedProfile, j ≤ i.serviceBrakeThreshold ∧
                      j > i.emergencyBrakeThreshold →
                      o.serviceBrakingCurve[j] = 1) ∧
                     (∀ j ∈ i.speedProfile, j > i.serviceBrakeThreshold →
                      o.emergencyBrakingCurve[j] = 1 ∧ o.serviceBrakingCurve[j] = 1)

example : Spec.pre { speedProfile := [50, 60, 70], emergencyBrakeThreshold := 60,
                     serviceBrakeThreshold := 70 } ∧
          Spec.post { speedProfile := [50, 60, 70], emergencyBrakeThreshold := 60,
                      serviceBrakeThreshold := 70 }
                    { emergencyBrakingCurve := [0, 1, 1], serviceBrakingCurve := [0, 1, 1] } := by
  unfold Spec; decide
