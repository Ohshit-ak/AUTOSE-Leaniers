import ContractForge
open ContractForge

-- 13.4.3: 13.4.3 The confirmation message shall commence at the end of the call or if the radio moves out of the call area. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Call where
  duration : Nat
  deriving DecidableEq, Repr

structure Input where
  callStarted : Bool
  radioMoved : Bool
  duration : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmationStarted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callStarted ∨ i.radioMoved
  post := fun i o => o.confirmationStarted = true ↔
    (i.callStarted → i.duration = 0) ∧
    (i.radioMoved → i.duration > 0)

example : Spec.pre { callStarted := true, radioMoved := false, duration := 0 } ∧
          Spec.post { callStarted := true, radioMoved := false, duration := 0 }
                    { confirmationStarted := true } := by
  unfold Spec; decide
