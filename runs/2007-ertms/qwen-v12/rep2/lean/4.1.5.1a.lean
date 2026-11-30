import ContractForge
open ContractForge

-- 4.1.5.1a: Transferring to Full Supervision shall occur automatically when a movement authority and all other necessary information is received through track-to-train transmission.
-- compiles: True · rejects_bad_example: True · checked: True

structure MovementAuthority where
  valid : Bool
  deriving DecidableEq, Repr

structure OtherInfo where
  present : Bool
  deriving DecidableEq, Repr

structure Input where
  movementAuthority : MovementAuthority
  otherInfo         : OtherInfo
  deriving DecidableEq, Repr

structure Output where
  inFullSupervision : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.movementAuthority.valid = true ∧ i.otherInfo.present = true
  post := fun i o => o.inFullSupervision = true

example : Spec.pre { movementAuthority := { valid := true },
                     otherInfo := { present := true } } ∧
          Spec.post { movementAuthority := { valid := true },
                      otherInfo := { present := true } }
                    { inFullSupervision := true } := by
  unfold Spec; decide
