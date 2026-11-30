import ContractForge
open ContractForge

-- 4.2.2.3: Together with the movement authority, the on board shall be able to receive one or more time-out(s) for certain sections of the movement authority, and shorten the movement authority accordingly when a time out expires.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  movementAuthority : String
  timeOuts         : List String
  deriving DecidableEq, Repr

structure Output where
  shortenedAuthority : String
  remainingTimeouts : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.movementAuthority ≠ "" ∧ i.timeOuts.Nodup
  post := fun i o => o.shortenedAuthority = i.movementAuthority ∧
                     o.remainingTimeouts = i.timeOuts ∧
                     (∀ t ∈ i.timeOuts, o.remainingTimeouts.contains t) ∧
                     (o.shortenedAuthority.length < i.movementAuthority.length →
                      ∃ t ∈ i.timeOuts, o.shortenedAuthority.length = i.movementAuthority.length - t.length)

example : Spec.pre { movementAuthority := "A123456789", timeOuts := ["B123456789", "C123456789"] } ∧
          Spec.post { movementAuthority := "A123456789", timeOuts := ["B123456789", "C123456789"] }
                    { shortenedAuthority := "A123456789", remainingTimeouts := ["B123456789", "C123456789"] } := by
  unfold Spec; decide
