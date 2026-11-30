import ContractForge
open ContractForge

-- 4.5.2.5b: The supervised speed shall not be shown on the DMI.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  supervisedSpeed : Nat
  deriving DecidableEq, Repr

structure Output where
  dmiDisplay : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.supervisedSpeed = 0
  post := fun i o => o.dmiDisplay = false

example : Spec.pre { supervisedSpeed := 0 } ∧
          Spec.post { supervisedSpeed := 0 } { dmiDisplay := false } := by
  unfold Spec; decide
