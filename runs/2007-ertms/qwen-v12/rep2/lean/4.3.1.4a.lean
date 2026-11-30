import ContractForge
open ContractForge

-- 4.3.1.4a: The ETCS trainborne equipment calculates the static train speed profile on the basis of infrastructure data and train data.
-- compiles: False · rejects_bad_example: None · checked: False

structure Infrastructure where
  length : Nat
  speedLimit : Nat
  deriving DecidableEq, Repr

structure Train where
  mass : Nat
  maxSpeed : Nat
  deriving DecidableEq, Repr

structure Input where
  infrastructure : Infrastructure
  train : Train
  deriving DecidableEq, Repr

structure Output where
  speedProfile : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.infrastructure.length > 0 ∧ i.train.mass > 0
  post := fun i o => o.speedProfile.length = i.infrastructure.length ∧
                     ∀ i j ∈ i.infrastructure.length,
                       (o.speedProfile[i] ≤ min i.j.speedLimit i.j.maxSpeed) ∧
                       (o.speedProfile[i] ≥ 0)

example : Spec.pre { infrastructure := { length := 100, speedLimit := 120 },
                     train := { mass := 1000, maxSpeed := 150 } } ∧
          Spec.post { infrastructure := { length := 100, speedLimit := 120 },
                      train := { mass := 1000, maxSpeed := 150 } }
                    { speedProfile := [100, 100, 100, ..., 100] } := by
  unfold Spec; decide
