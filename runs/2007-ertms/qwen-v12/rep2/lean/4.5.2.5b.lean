import ContractForge
open ContractForge

-- 4.5.2.5b: The supervised speed shall not be shown on the DMI.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  speed : Nat
  deriving DecidableEq, Repr

structure Output where
  speed : Nat
  showing : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.speed = 0
  post := fun i o => o.showing = false

example : Spec.pre { speed := 0 } ∧ Spec.post { speed := 0 } { showing := false } := by
  unfold Spec; decide
