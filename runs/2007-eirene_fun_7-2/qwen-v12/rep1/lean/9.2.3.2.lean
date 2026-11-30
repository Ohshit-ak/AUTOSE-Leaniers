import ContractForge
open ContractForge

-- 9.2.3.2: 9.2.3.2 Every on-engine/coach function shall be identified by a unique standard number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionName : String
  number       : Nat
  deriving DecidableEq, Repr

structure Output where
  functionNumber : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionName ≠ ""
  post := fun i o => o.functionNumber = i.number

example : Spec.pre { functionName := "brake", number := 1 } ∧
          Spec.post { functionName := "brake", number := 1 }
                    { functionNumber := 1 } := by
  unfold Spec; decide
