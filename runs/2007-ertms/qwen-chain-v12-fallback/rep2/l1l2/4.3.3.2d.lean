import ContractForge
open ContractForge

-- 4.3.3.2d: If the release speed is calculated on board it shall ensure that the train will stop before reaching the danger point

-- L0 spec

structure Input where
  releaseSpeed : Nat
  distanceToDangerPoint : Nat
  trainDeceleration : Nat
  deriving DecidableEq, Repr

structure Output where
  stopBeforeDanger : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.releaseSpeed ∧ 0 < i.distanceToDangerPoint ∧ 0 < i.trainDeceleration
  post := fun i o => o.stopBeforeDanger ↔
    (i.distanceToDangerPoint ≤ (i.releaseSpeed * i.releaseSpeed) / (2 * i.trainDeceleration))

example : Spec.pre { releaseSpeed := 50, distanceToDangerPoint := 250, trainDeceleration := 10 } ∧ Spec.post { releaseSpeed := 50, distanceToDangerPoint := 250, trainDeceleration := 10 } { stopBeforeDanger := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { stopBeforeDanger := decide ((x.distanceToDangerPoint ≤ (x.releaseSpeed * x.releaseSpeed) / (2 * x.trainDeceleration))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
