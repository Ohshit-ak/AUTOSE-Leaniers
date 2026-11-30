import ContractForge
open ContractForge

-- 4/usability/R8: Minimizing navigation effort: The number of navigation steps needed to reach a certain piece of content should be minimized as long as different mental models, navigation strategies and tasks of the user are taken into account.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  navigationSteps : Nat
  deriving DecidableEq, Repr

structure Output where
  navigationSteps : Nat
  contentReached  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.navigationSteps
  post := fun i o => o.contentReached = true ↔
    i.navigationSteps = o.navigationSteps ∧
    (o.navigationSteps ≤ 3 ∨
     (o.navigationSteps = 4 ∧
      (i.navigationSteps = 4 ∨
       i.navigationSteps = 5)))

example : Spec.pre { navigationSteps := 4 } ∧
          Spec.post { navigationSteps := 4 }
                    { contentReached := true, navigationSteps := 4 } := by
  unfold Spec; decide
