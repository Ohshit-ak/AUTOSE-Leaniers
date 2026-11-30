import ContractForge
open ContractForge

-- 3.19.2/R31: Global hot key cannot be changed
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  hotKey : String
  deriving DecidableEq, Repr

structure Output where
  hotKey : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.hotKey ≠ ""
  post := fun i o => o.hotKey = i.hotKey

example : Spec.pre { hotKey := "Ctrl+S" } ∧ Spec.post { hotKey := "Ctrl+S" } { hotKey := "Ctrl+S" } := by
  unfold Spec; decide
