import ContractForge
open ContractForge

-- REQ-2#3: Sending the hyperlink to the default browser will take less than 1 second.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros < 1000000 ∧
                     (o.elapsedMicros = i.elapsedMicros + 1000000 ∨
                      o.elapsedMicros = 0)

example : Spec.pre { elapsedMicros := 0 } ∧ Spec.post { elapsedMicros := 0 } { elapsedMicros := 0 } := by
  unfold Spec; decide
