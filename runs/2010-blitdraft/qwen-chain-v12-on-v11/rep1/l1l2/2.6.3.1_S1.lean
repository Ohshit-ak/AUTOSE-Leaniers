import ContractForge
open ContractForge

-- 2.6.3.1/S1: The Development Team shall perform weekly integrations of the [SYSTEM NAME] system and deploy these system updates to the Staging environment.

-- L0 spec

structure Input where
  weekNumber : Nat
  deriving DecidableEq, Repr

structure Output where
  deploymentSuccessful : Bool
  message              : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 1 ≤ i.weekNumber
  post := fun i o => (o.deploymentSuccessful = true ↔
    i.weekNumber % 2 = 0) ∧
    (o.deploymentSuccessful = false →
    o.message = "Integration and deployment failed this week.")

example : Spec.pre { weekNumber := 2 } ∧
          Spec.post { weekNumber := 2 }
                    { deploymentSuccessful := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  deploymentSuccessful : Bool
  message              : String
  deriving DecidableEq, Repr

def ComputeDeploymentContract : Contract Input Mid where
  pre  := fun i => 1 ≤ i.weekNumber
  post := fun i m => m.deploymentSuccessful = (i.weekNumber % 2 = 0) ∧
                     (m.deploymentSuccessful = false →
                     m.message = "Integration and deployment failed this week.")

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.deploymentSuccessful = m.deploymentSuccessful ∧
                     o.message = if m.deploymentSuccessful then "" else m.message

theorem po1 : Contract.Compatible ComputeDeploymentContract FormatMessageContract := by
  discharge_po1 [ComputeDeploymentContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (ComputeDeploymentContract.seq FormatMessageContract) Spec := by
  discharge_po2 [ComputeDeploymentContract, FormatMessageContract, Spec]

-- L2 ComputeDeploymentContract (success=True)

def ComputeDeploymentContractImpl (x : Input) : Mid :=
  { deploymentSuccessful := x.weekNumber % 2 = 0,
    message := if x.weekNumber % 2 = 0 then "" else "Integration and deployment failed this week." }

theorem ComputeDeploymentContractImpl_ok : ComputeDeploymentContract.Satisfies ComputeDeploymentContractImpl := by
  discharge_po3 [ComputeDeploymentContract, ComputeDeploymentContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { deploymentSuccessful := x.deploymentSuccessful,
    message := if x.deploymentSuccessful then "" else x.message }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ ComputeDeploymentContractImpl) :=
  Contract.system_sound po1 po2 ComputeDeploymentContractImpl_ok FormatMessageContractImpl_ok
