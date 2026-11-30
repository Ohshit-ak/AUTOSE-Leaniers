import ContractForge
open ContractForge

-- 4.1.5.1b: It shall be possible for the trackside to ask a driver for confirmation about the occupancy of the track ahead before sending a Full Supervision movement authority.
-- compiles: True · rejects_bad_example: True · checked: True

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
