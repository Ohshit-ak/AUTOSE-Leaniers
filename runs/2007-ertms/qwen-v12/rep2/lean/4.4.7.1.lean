import ContractForge
open ContractForge

-- 4.4.7.1: It shall be possible to drive the train backwards in a supervised way (speed and distance) according to information received from trackside
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  speed : Nat
  distance : Nat
  deriving DecidableEq, Repr

structure Output where
  reversed : Bool
  distanceTraveled : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.speed ∧ 0 < i.distance
  post := fun i o => (o.reversed = true ↔ 0 < i.distance) ∧
                     (o.distanceTraveled = i.distance → o.reversed = true) ∧
                     (o.distanceTraveled = 0 → o.reversed = false) ∧
                     (o.reversed = true → o.distanceTraveled ≤ i.speed)

example : Spec.pre { speed := 5, distance := 100 } ∧
          Spec.post { speed := 5, distance := 100 }
                    { reversed := true, distanceTraveled := 5 } := by
  unfold Spec; decide
