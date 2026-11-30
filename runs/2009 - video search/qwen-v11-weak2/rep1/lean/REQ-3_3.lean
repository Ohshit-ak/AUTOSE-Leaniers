import ContractForge
open ContractForge

-- REQ-3#3: Loading the program will take less than 10 seconds.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.elapsedMicros < 10000000
  post := fun i o => o.elapsedMicros = i.elapsedMicros + 1000000

example : Spec.pre { elapsedMicros := 9000000 } ∧
          Spec.post { elapsedMicros := 9000000 } { elapsedMicros := 10000000 } := by
  unfold Spec; decide
