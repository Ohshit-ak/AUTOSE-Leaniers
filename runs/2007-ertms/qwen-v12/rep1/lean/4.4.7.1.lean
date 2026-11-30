import ContractForge
open ContractForge

-- 4.4.7.1: It shall be possible to drive the train backwards in a supervised way (speed and distance) according to information received from trackside
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  speed  : Nat
  distance : Nat
  distanceTraveled : Nat
  deriving DecidableEq, Repr

structure Output where
  reversed : Bool
  distanceTraveled : Nat
  speed : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.speed ∧ 0 < i.distance
  post := fun i o => (o.reversed = true ↔
    o.distanceTraveled = i.distance ∧
    o.speed = 0) ∧
    (o.reversed = false →
    o.distanceTraveled = 0)

example : Spec.pre { speed := 5, distance := 100, distanceTraveled := 0 } ∧
          Spec.post { speed := 5, distance := 100, distanceTraveled := 0 }
                    { reversed := true, distanceTraveled := 100, speed := 0 } := by
  unfold Spec; decide
