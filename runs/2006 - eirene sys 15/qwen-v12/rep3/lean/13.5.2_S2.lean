import ContractForge
open ContractForge

-- 13.5.2/S2: The application must be able to deduce that a confirmation is necessary from the call priority, as all calls of 'Railway emergency' priority must be confirmed.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callPriority : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmationNeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callPriority = 1  -- Assuming 1 is the 'Railway emergency' priority
  post := fun i o => o.confirmationNeeded = true

example : Spec.pre { callPriority := 1 } ∧ Spec.post { callPriority := 1 } { confirmationNeeded := true } := by
  unfold Spec; decide
