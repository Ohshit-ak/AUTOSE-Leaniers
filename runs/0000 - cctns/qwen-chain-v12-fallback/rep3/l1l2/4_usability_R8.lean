import ContractForge
open ContractForge

-- 4/usability/R8: Minimizing navigation effort: The number of navigation steps needed to reach a certain piece of content should be minimized as long as different mental models, navigation strategies and tasks of the user are taken into account.

-- L0 spec

structure Input where
  task : String
  navigationSteps : Nat
  totalSteps : Nat
  isMinimized : Bool
  deriving DecidableEq, Repr

structure Output where
  task : String
  navigationSteps : Nat
  totalSteps : Nat
  deriving DecidableEq, Repr

-- An item is wanted if its navigation steps match the input navigation steps and the total steps are minimized.
def Wanted (i : Input) (it : Output) : Bool :=
  it.navigationSteps = i.navigationSteps ∧
  (i.isMinimized → it.totalSteps = i.navigationSteps) ∧
  (¬ i.isMinimized → it.totalSteps > i.navigationSteps)

def Spec : Contract Input Output where
  pre  := fun i => i.navigationSteps > 0
  post := fun i o => o.task = i.task ∧
                     o.navigationSteps = i.navigationSteps ∧
                     o.totalSteps = i.totalSteps ∧
                     Wanted i o

example : Spec.pre { task := "Find product details", navigationSteps := 4, totalSteps := 4, isMinimized := true } ∧
          Spec.post { task := "Find product details", navigationSteps := 4, totalSteps := 4, isMinimized := true }
                    { task := "Find product details", navigationSteps := 4, totalSteps := 4 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { task := x.task,
    navigationSteps := x.navigationSteps,
    totalSteps := x.totalSteps }
