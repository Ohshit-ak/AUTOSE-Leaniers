import ContractForge
open ContractForge

-- 4.1.5.1b: It shall be possible for the trackside to ask a driver for confirmation about the occupancy of the track ahead before sending a Full Supervision movement authority.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  track_occupancy : String
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  track_occupancy : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.track_occupancy = "unknown"
  post := fun i o => o.confirmed = true ∧
                     (o.track_occupancy = i.track_occupancy) ∧
                     (o.confirmed = true ↔ i.track_occupancy = "unknown")

example : Spec.pre { track_occupancy := "unknown" } ∧
          Spec.post { track_occupancy := "unknown" }
                    { confirmed := true, track_occupancy := "unknown" } := by
  unfold Spec; decide
