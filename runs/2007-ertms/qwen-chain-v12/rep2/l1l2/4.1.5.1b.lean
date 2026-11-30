import ContractForge
open ContractForge

-- 4.1.5.1b: It shall be possible for the trackside to ask a driver for confirmation about the occupancy of the track ahead before sending a Full Supervision movement authority.

-- L0 spec

structure Input where
  track_occupancy : Bool
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  movement_authority : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.track_occupancy ∈ [true, false]
  post := fun i o => (o.movement_authority = true ↔
    i.track_occupancy = true ∧ o.confirmed = true) ∧
                     (o.movement_authority = false ↔
    i.track_occupancy = false)

example : Spec.pre { track_occupancy := true } ∧
          Spec.post { track_occupancy := true }
                    { confirmed := true, movement_authority := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmed := x.track_occupancy,
    movement_authority := decide (x.track_occupancy = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
