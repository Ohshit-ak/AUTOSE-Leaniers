import ContractForge
open ContractForge

-- 13.4.7: 13.4.7 The confirmation message shall be received at the central location with a 99% probability of success within 5 minutes of call termination. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.success ↔ o.elapsedMicros ≤ 300000000

example : Spec.pre {} ∧ Spec.post {} { success := true, elapsedMicros := 299999999 } := by
  unfold Spec; decide
