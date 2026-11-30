import ContractForge
open ContractForge

-- 4.2.3.1: Using train data and infrastructure data, braking curves shall be calculated taking into account the target information but not the location of vehicles occupying the track.

-- L0 spec

structure Train where
  speed : Nat
  distance : Nat
  deriving DecidableEq, Repr

structure Infrastructure where
  occupied : List Train
  distance : Nat
  deriving DecidableEq, Repr

structure Input where
  target : Train
  infrastructure : Infrastructure
  deriving DecidableEq, Repr

structure Output where
  brakingCurve : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.infrastructure.occupied.Nodup
  post := fun i o => o.brakingCurve.length ≤ i.infrastructure.distance ∧
                     (∀ d ∈ o.brakingCurve, 0 ≤ d) ∧
                     (∀ d ∈ o.brakingCurve, d ≤ i.target.speed) ∧
                     (∃ d ∈ o.brakingCurve, d = i.target.speed)

example : Spec.pre { target := { speed := 60, distance := 100 },
                     infrastructure := { occupied := [{ speed := 50, distance := 50 }],
                                         distance := 150 } } ∧
          Spec.post { target := { speed := 60, distance := 100 },
                      infrastructure := { occupied := [{ speed := 50, distance := 50 }],
                                          distance := 150 } }
                    { brakingCurve := [60, 59, 58, 57, 56, 55, 54, 53, 52, 51, 50, 49, 48, 47, 46, 45, 44, 43, 42, 41, 40, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { brakingCurve := List.range x.target.speed }
