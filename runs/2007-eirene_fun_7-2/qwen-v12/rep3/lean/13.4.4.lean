import ContractForge
open ContractForge

-- 13.4.4: 13.4.4 If the radio loses contact with the network, the mechanism shall commence as soon as possible on regaining communications, for up to a maximum of 5 minutes without achieving contact. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  maxMicros     : Nat := 300000000
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ o.maxMicros

example : Spec.pre {} ∧ Spec.post {} { elapsedMicros := 250000000, maxMicros := 300000000 } := by
  unfold Spec; decide
