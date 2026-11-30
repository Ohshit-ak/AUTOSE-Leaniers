import ContractForge
open ContractForge

-- 4.2.3.1: Using train data and infrastructure data, braking curves shall be calculated taking into account the target information but not the location of vehicles occupying the track.
-- compiles: False · rejects_bad_example: None · checked: False

structure Train where
  speed : Nat
  target : Nat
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
  post := fun i o => o.brakingCurves.length = i.trains.length ∧
                     ∀ (t : Train) (i : Input) (o : Output),
                     t ∈ i.trains →
                     o.brakingCurves[t] = t.speed - (t.target - t.speed) / 2

example : Spec.pre { trains := [{ speed := 50, target := 60 }],
                     infrastructure := { occupied := [] } } ∧
          Spec.post { trains := [{ speed := 50, target := 60 }],
                      infrastructure := { occupied := [] } }
                    { brakingCurves := [25] } := by
  unfold Spec; decide
