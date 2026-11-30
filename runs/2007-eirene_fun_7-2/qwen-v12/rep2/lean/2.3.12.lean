import ContractForge
open ContractForge

-- 2.3.12: 2.3.12 Where fax functionality is provided, it shall be possible to interrupt the fax to make or receive a high priority voice or data call. (M) Train control applications
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  faxInterrupted : Bool
  voiceCallPriority : Nat
  dataCallPriority : Nat
  deriving DecidableEq, Repr

structure Output where
  faxInterrupted : Bool
  voiceCallInProgress : Bool
  dataCallInProgress : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.faxInterrupted = true
  post := fun i o => (o.voiceCallInProgress = true ↔ i.voiceCallPriority > 0) ∧
                     (o.dataCallInProgress = true ↔ i.dataCallPriority > 0) ∧
                     (o.faxInterrupted = true ↔ o.voiceCallInProgress ∨ o.dataCallInProgress)

example : Spec.pre { faxInterrupted := true, voiceCallPriority := 5, dataCallPriority := 3 } ∧ Spec.post { faxInterrupted := true, voiceCallPriority := 5, dataCallPriority := 3 } { faxInterrupted := true, voiceCallInProgress := true, dataCallInProgress := true } := by
  unfold Spec; decide
