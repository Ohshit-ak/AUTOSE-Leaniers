import ContractForge
open ContractForge

-- 2.2.3/S1: The product must count and display the number of the user' asction.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  actionCount : Nat
  deriving DecidableEq, Repr

structure Output where
  shownCount : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.actionCount
  post := fun i o => o.shownCount = i.actionCount

example : Spec.pre { actionCount := 5 } ∧
          Spec.post { actionCount := 5 } { shownCount := 5 } := by
  unfold Spec; decide
