import ContractForge
open ContractForge

-- 4.2.3.1: Using train data and infrastructure data, braking curves shall be calculated taking into account the target information but not the location of vehicles occupying the track.
-- compiles: False · rejects_bad_example: None · checked: False

structure Train where
  id     : Nat
  speed  : Nat
  braking : Nat
  deriving DecidableEq, Repr

structure Infrastructure where
  sections : List Section
  deriving DecidableEq, Repr

structure Section where
  id    : Nat
  length: Nat
  occupied : Bool
  deriving DecidableEq, Repr

structure Input where
  trains : List Train
  infra  : Infrastructure
  targetSpeed : Nat
  deriving DecidableEq, Repr

structure Output where
  brakingCurves : List (Nat × Nat)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.infra.sections.Nodup ∧
                 i.trains.length > 0 ∧
                 0 < i.targetSpeed
  post := fun i o => 
    (∀ t ∈ i.trains, ∃ curve ∈ o.brakingCurves, curve.1 = t.id ∧
      curve.2 = (if t.speed ≤ i.targetSpeed then 0 else t.speed - i.targetSpeed)) ∧
    o.brakingCurves.length = i.trains.length

example : Spec.pre { trains := [{ id := 1, speed := 60, braking := 10 },
                                 { id := 2, speed := 70, braking := 15 }],
                     infra := { sections := [{ id := 1, length := 1000, occupied := false },
                                             { id := 2, length := 1500, occupied := false }] },
                     targetSpeed := 50 } ∧
          Spec.post { trains := [{ id := 1, speed := 60, braking := 10 },
                                 { id := 2, speed := 70, braking := 15 }],
                      infra := { sections := [{ id := 1, length := 1000, occupied := false },
                                              { id := 2, length := 1500, occupied := false }] },
                      targetSpeed := 50 }
                    { brakingCurves := [{ 1, 10 }, { 2, 15 }] } := by
  unfold Spec; decide
