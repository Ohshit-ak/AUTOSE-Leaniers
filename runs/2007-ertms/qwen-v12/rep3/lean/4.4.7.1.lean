import ContractForge
open ContractForge

-- 4.4.7.1: It shall be possible to drive the train backwards in a supervised way (speed and distance) according to information received from trackside
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  speedLimit : Nat
  distance   : Nat
  speed      : Nat
  distanceTraveled : Nat
  deriving DecidableEq, Repr

structure Output where
  reversed   : Bool
  speed      : Nat
  distanceTraveled : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.speedLimit ∧ 0 < i.distance
  post := fun i o => (o.reversed = true ↔
    i.speed ≤ i.speedLimit ∧ i.distance = i.distanceTraveled) ∧
                     (o.reversed = false → o.speed = 0 ∧ o.distanceTraveled = 0)

example : Spec.pre { speedLimit := 30, distance := 100, speed := 10, distanceTraveled := 100 } ∧
          Spec.post { speedLimit := 30, distance := 100, speed := 10, distanceTraveled := 100 }
                    { reversed := true, speed := 10, distanceTraveled := 100 } := by
  unfold Spec; decide
