import ContractForge
open ContractForge

-- 5.2.2ii: 5.2.2ii Picking up the handset shall transfer the communication to the handset and reduce the loudspeaker volume to its minimum level. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure CallState where
  volume : Nat
  deriving DecidableEq, Repr

structure Input where
  handsetPickedUp : Bool
  volume          : Nat
  deriving DecidableEq, Repr

structure Output where
  volume          : Nat
  communicating   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetPickedUp = true
  post := fun i o => o.communicating = true ∧
                     o.volume = 0 ∧
                     o.volume = i.volume.min 0

example : Spec.pre { handsetPickedUp := true, volume := 5 } ∧
          Spec.post { handsetPickedUp := true, volume := 5 }
                    { volume := 0, communicating := true } := by
  unfold Spec; decide
