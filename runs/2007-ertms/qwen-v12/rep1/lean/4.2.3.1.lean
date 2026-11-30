import ContractForge
open ContractForge

-- 4.2.3.1: Using train data and infrastructure data, braking curves shall be calculated taking into account the target information but not the location of vehicles occupying the track.
-- compiles: False · rejects_bad_example: None · checked: False

structure Train where
  speed : Nat
  targetSpeed : Nat
  deriving DecidableEq, Repr

structure Infrastructure where
  occupied : List Train
  deriving DecidableEq, Repr

structure Input where
  trains : List Train
  infrastructure : Infrastructure
  deriving DecidableEq, Repr

structure Output where
  brakingCurves : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trains.Nodup
  post := fun i o => 
    o.brakingCurves.length = i.trains.length ∧
    ∀ (t : Train) (i : Nat) (o : Nat) (h : i < o) (b : Nat) (c : Nat),
    o.brakingCurves[i] = b ∧
    c = (if t.speed ≤ t.targetSpeed then 0 else t.speed - t.targetSpeed) ∧
    (b ≤ c ↔ t.speed ≤ t.targetSpeed) ∧
    (b = c ↔ t.speed = t.targetSpeed) ∧
    (b < c ↔ t.speed > t.targetSpeed) ∧
    (∀ t' ∈ i.infrastructure.occupied, t' ≠ t)

example : Spec.pre { trains := [{ speed := 60, targetSpeed := 50 }],
                     infrastructure := { occupied := [] } } ∧
          Spec.post { trains := [{ speed := 60, targetSpeed := 50 }],
                      infrastructure := { occupied := [] } }
                    { brakingCurves := [10] } := by
  unfold Spec; decide
