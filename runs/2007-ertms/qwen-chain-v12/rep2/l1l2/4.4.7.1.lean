import ContractForge
open ContractForge

-- 4.4.7.1: It shall be possible to drive the train backwards in a supervised way (speed and distance) according to information received from trackside

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { reversed := decide (0 < x.distance),
    distanceTraveled := if 0 < x.distance then min x.distance x.speed else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
