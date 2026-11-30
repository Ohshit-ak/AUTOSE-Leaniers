import ContractForge
open ContractForge

-- 4/usability/R8: Minimizing navigation effort: The number of navigation steps needed to reach a certain piece of content should be minimized as long as different mental models, navigation strategies and tasks of the user are taken into account.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  navigationSteps : Nat
  deriving DecidableEq, Repr

structure Output where
  navigationSteps : Nat
  contentReached : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.navigationSteps > 0
  post := fun i o => o.navigationSteps ≤ i.navigationSteps ∧
                     (o.contentReached = "specific piece of content" ↔
                      o.navigationSteps = i.navigationSteps - 1)

example : Spec.pre { navigationSteps := 3 } ∧
          Spec.post { navigationSteps := 3 }
                    { navigationSteps := 2, contentReached := "specific piece of content" } := by
  unfold Spec; decide
