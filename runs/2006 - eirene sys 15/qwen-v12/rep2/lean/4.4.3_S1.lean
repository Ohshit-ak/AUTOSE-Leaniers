import ContractForge
open ContractForge

-- 4.4.3/S1: If the attempt to establish a Railway emergency call is not successful after 2 seconds, an indication shall be provided to the user of the status of the establishment request procedure.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  status        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 2000000 ∧ o.status = false

example : Spec.pre {} ∧ Spec.post {} { elapsedMicros := 1999999, status := false } := by
  unfold Spec; decide
