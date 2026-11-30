import ContractForge
open ContractForge

-- 4.1.5.1a: Transferring to Full Supervision shall occur automatically when a movement authority and all other necessary information is received through track-to-train transmission.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  movementAuthority : String
  otherInfo         : String
  deriving DecidableEq, Repr

structure Output where
  inFullSupervision : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.movementAuthority ≠ "" ∧ i.otherInfo ≠ ""
  post := fun i o => o.inFullSupervision = true

example : Spec.pre { movementAuthority := "MA123", otherInfo := "info123" } ∧
          Spec.post { movementAuthority := "MA123", otherInfo := "info123" }
                    { inFullSupervision := true } := by
  unfold Spec; decide
