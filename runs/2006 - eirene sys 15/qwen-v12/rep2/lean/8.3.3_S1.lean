import ContractForge
open ContractForge

-- 8.3.3/S1: The terminal of the controller should receive a single DTMF grant tone "#" of duration 100ms ± 5ms sent by the network if it has detected the 3-digit DTMF sequence "###" and if the controller was not previously talking.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  dtmfSequence : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  dtmfSequence : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dtmfSequence.length = 3 ∧ i.dtmfSequence.toList.all (· = '3')
  post := fun i o => (o.dtmfSequence = "#" ∧ o.elapsedMicros ≤ 100000) ↔
                     (i.dtmfSequence = "###" ∧ o.elapsedMicros ≤ 5000)

example : Spec.pre { dtmfSequence := "333", elapsedMicros := 4999 } ∧ Spec.post { dtmfSequence := "333", elapsedMicros := 4999 } { dtmfSequence := "#", elapsedMicros := 100001 } := by
  unfold Spec; decide
