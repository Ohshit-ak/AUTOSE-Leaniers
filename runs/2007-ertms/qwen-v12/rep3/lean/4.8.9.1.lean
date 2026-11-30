import ContractForge
open ContractForge

-- 4.8.9.1: It shall be possible to send fixed text messages from track to train
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.sent = true ∧
                     (o.message = i.message)

example : Spec.pre { message := "Track to train: Please proceed with caution." } ∧
          Spec.post { message := "Track to train: Please proceed with caution." }
                    { sent := true, message := "Track to train: Please proceed with caution." } := by
  unfold Spec; decide
