import ContractForge
open ContractForge

-- 9.2.3.2: 9.2.3.2 Every on-engine/coach function shall be identified by a unique standard number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionName : String
  deriving DecidableEq, Repr

structure Output where
  standardNumber : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionName ≠ ""
  post := fun i o => o.standardNumber = 1 + (i.functionName.length % 1000)

example : Spec.pre { functionName := "a" } ∧ Spec.post { functionName := "a" } { standardNumber := 2 } := by
  unfold Spec; decide
