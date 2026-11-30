import ContractForge
open ContractForge

-- 3.19.2/R31: Global hot key cannot be changed
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  globalHotKey : String
  deriving DecidableEq, Repr

structure Output where
  globalHotKey : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.globalHotKey ≠ ""
  post := fun i o => o.globalHotKey = i.globalHotKey

example : Spec.pre { globalHotKey := "Ctrl+S" } ∧
          Spec.post { globalHotKey := "Ctrl+S" } { globalHotKey := "Ctrl+S" } := by
  unfold Spec; decide
