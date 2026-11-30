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
  power : Nat
  deriving DecidableEq, Repr

structure Input where
  infrastructure : Infrastructure
  train : Train
  deriving DecidableEq, Repr

structure Output where
  speedProfile : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.infrastructure.length > 0 ∧ i.train.mass > 0 ∧ i.train.power > 0
  post := fun i o => o.speedProfile.length = i.infrastructure.length ∧
                     ∀ iₙ ∈ i.infrastructure.length, o.speedProfile[iₙ] ≤ i.infrastructure.speedLimit ∧
                     (o.speedProfile[iₙ] = i.infrastructure.speedLimit ↔
                      i.train.power / i.train.mass * (i.infrastructure.length - iₙ) ≥ i.infrastructure.speedLimit)

example : Spec.pre { infrastructure := { length := 100, speedLimit := 120 },
                     train := { mass := 1000, power := 50000 } } ∧
          Spec.post { infrastructure := { length := 100, speedLimit := 120 },
                      train := { mass := 1000, power := 50000 } }
                    { speedProfile := [120, 120, 120, 120, 120, 120, 120, 120, 120, 120] } := by
  unfold Spec; decide
