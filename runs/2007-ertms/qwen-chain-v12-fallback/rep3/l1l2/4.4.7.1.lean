import ContractForge
open ContractForge

-- 4.4.7.1: It shall be possible to drive the train backwards in a supervised way (speed and distance) according to information received from trackside

-- L0 spec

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

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { reversed := decide (x.speed ≤ x.speedLimit ∧ x.distance = x.distanceTraveled),
    speed := if x.speed ≤ x.speedLimit ∧ x.distance = x.distanceTraveled then x.speed else 0,
    distanceTraveled := if x.speed ≤ x.speedLimit ∧ x.distance = x.distanceTraveled then x.distanceTraveled else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
