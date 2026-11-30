import ContractForge
open ContractForge

-- 4.3.3.3: When the train is stationary or after a certain time (e.g. the time for "route releasing" of the overlap, the release speed calculation shall be based on the distance to the danger point (if calculated on-board). The condition for this change shall be defined for each target as infrastructure data.

-- L0 spec

structure Input where
  distanceToDangerPoint : Nat
  timeSinceStationary   : Nat
  releaseSpeedCondition  : Nat
  deriving DecidableEq, Repr

structure Output where
  releaseSpeed : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distanceToDangerPoint > 0 ∧ i.releaseSpeedCondition > 0
  post := fun i o => (o.releaseSpeed = 0 ↔ i.timeSinceStationary < i.releaseSpeedCondition) ∧
                     (o.releaseSpeed ≠ 0 ↔ i.timeSinceStationary ≥ i.releaseSpeedCondition ∧
                      o.releaseSpeed = i.distanceToDangerPoint)

example : Spec.pre { distanceToDangerPoint := 100, timeSinceStationary := 50, releaseSpeedCondition := 60 } ∧
          Spec.post { distanceToDangerPoint := 100, timeSinceStationary := 50, releaseSpeedCondition := 60 }
                    { releaseSpeed := 0 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { releaseSpeed := if x.timeSinceStationary < x.releaseSpeedCondition then 0 else x.distanceToDangerPoint }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
