import ContractForge
open ContractForge

-- 4/usability/R8: Minimizing navigation effort: The number of navigation steps needed to reach a certain piece of content should be minimized as long as different mental models, navigation strategies and tasks of the user are taken into account.

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  navigationSteps : Nat
  interimStep : Nat
  deriving DecidableEq, Repr

def ComputeIntermediateStepContract : Contract Input Mid where
  pre  := fun i => i.navigationSteps > 0
  post := fun i m => m.navigationSteps = i.navigationSteps ∧
                     m.interimStep = i.navigationSteps - 1

def DetermineContentContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.navigationSteps = m.interimStep ∧
                     (o.contentReached = "specific piece of content" ↔ o.navigationSteps = m.interimStep)

theorem po1 : Contract.Compatible ComputeIntermediateStepContract DetermineContentContract := by
  discharge_po1 [ComputeIntermediateStepContract, DetermineContentContract, Spec]

theorem po2 : Contract.Refines (ComputeIntermediateStepContract.seq DetermineContentContract) Spec := by
  discharge_po2 [ComputeIntermediateStepContract, DetermineContentContract, Spec]

-- L2 ComputeIntermediateStepContract (success=True)

def ComputeIntermediateStepContractImpl (x : Input) : Mid :=
  { navigationSteps := x.navigationSteps,
    interimStep := x.navigationSteps - 1 }

theorem ComputeIntermediateStepContractImpl_ok : ComputeIntermediateStepContract.Satisfies ComputeIntermediateStepContractImpl := by
  discharge_po3 [ComputeIntermediateStepContract, ComputeIntermediateStepContractImpl]

-- L2 DetermineContentContract (success=False)

def DetermineContentContractImpl (x : Mid) : Output :=
  { navigationSteps := x.interimStep,
    contentReached := if x.interimStep = 0 then "not reached" else "specific piece of content" }
