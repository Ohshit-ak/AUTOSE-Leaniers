import ContractForge
open ContractForge

-- 4.4.1.2: Information received shall not influence the traction unit(s) with in-operative cabs.

-- L0 spec

structure TractionUnit where
  cabStatus : Bool -- true if the cab is in-operative, false otherwise
  powerLevel : Nat -- power level of the traction unit
  deriving DecidableEq, Repr

structure Input where
  cabStatuses : List Bool
  powerLevels : List Nat
  deriving DecidableEq, Repr

structure Output where
  cabStatuses : List Bool
  powerLevels : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabStatuses.Nodup ∧ i.powerLevels.Nodup
  post := fun i o => (o.cabStatuses = i.cabStatuses ∧ o.powerLevels = i.powerLevels) ∧
                     (o.cabStatuses.all (fun c => c ∨ (i.powerLevels.length = o.powerLevels.length)))

example : Spec.pre { cabStatuses := [true, false], powerLevels := [50, 75] } ∧
          Spec.post { cabStatuses := [true, false], powerLevels := [50, 75] }
                     { cabStatuses := [true, false], powerLevels := [50, 75] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { cabStatuses := x.cabStatuses,
    powerLevels := x.powerLevels }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
