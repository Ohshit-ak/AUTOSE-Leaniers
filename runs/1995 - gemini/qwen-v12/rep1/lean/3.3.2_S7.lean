import ContractForge
open ContractForge

-- 3.3.2/S7: Microprocessor software in particular tends to contain hardware specific software, though one should try to keep it as hardware independent as possible, isolating different software layers.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  deriving DecidableEq, Repr

structure Output where
  deriving DecidableEq, Repr

-- IMPL: Hardware independent software

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o = {}

example : Spec.pre {} ∧ Spec.post {} {} := by
  unfold Spec; decide
