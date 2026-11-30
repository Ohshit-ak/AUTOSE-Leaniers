import ContractForge
open ContractForge

-- 3.7.2/S1: The network shall terminate the ongoing VGCS/VBS call if it receives the 3-digit sequence "***" transmitted via DTMF signals.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  sequence : String
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  deriving DecidableEq, Repr

-- IMPL: The network terminates the ongoing VGCS/VBS call if it receives the 3-digit sequence "***" via DTMF signals.

def Spec : Contract Input Output where
  pre  := fun i => i.sequence.length = 3 ∧ i.sequence.toList.all Char.isDigit = true
  post := fun i o => (o.terminated = true ↔ i.sequence = "3**")

example : Spec.pre { sequence := "111" } ∧ Spec.post { sequence := "111" } { terminated := false } := by
  unfold Spec; decide
