import ContractForge
open ContractForge

-- 8.3.2/S1: A group call controller who wishes to start talking (except in the case of an originator, a joiner or a re-joiner speaking for the first time5) shall indicate his wish, for example by pressing the PTT button, whereupon the 3-digit DTMF sequence "###" shall be transferred.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callerType : String
  deriving DecidableEq, Repr

structure Output where
  sequenceSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callerType ≠ "originator" ∧ i.callerType ≠ "joiner" ∧
                  i.callerType ≠ "re-joiner" ∧ i.callerType ≠ "first-time speaker"
  post := fun i o => o.sequenceSent = true ↔ i.callerType = "speaker"

example : Spec.pre { callerType := "speaker" } ∧
          Spec.post { callerType := "speaker" }
                    { sequenceSent := true } := by
  unfold Spec; decide
