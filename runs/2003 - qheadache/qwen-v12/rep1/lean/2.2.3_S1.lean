import ContractForge
open ContractForge

-- 2.2.3/S1: The product must count and display the number of the user' asction.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  actionNumber : Nat
  actionCount  : Nat
  deriving DecidableEq, Repr

structure Output where
  displayedCount : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.actionNumber = i.actionCount
  post := fun i o => o.displayedCount = i.actionCount + 1

example : Spec.pre { actionNumber := 5, actionCount := 5 } ∧
          Spec.post { actionNumber := 5, actionCount := 5 }
                    { displayedCount := 6 } := by
  unfold Spec; decide
