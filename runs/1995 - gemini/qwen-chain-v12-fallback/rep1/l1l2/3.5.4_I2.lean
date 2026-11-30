import ContractForge
open ContractForge

-- 3.5.4/I2: The method of upgrading the system to add capabilities and performance. Areas where upgrades are anticipated should be identified with an estimate of the required effort and resources.

-- L0 spec

structure Input where
  currentCapabilities : String
  estimateEffort     : Nat
  estimateResources  : String
  deriving DecidableEq, Repr

structure Output where
  upgradedSystem     : String
  actualEffort      : Nat
  actualResources   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentCapabilities ≠ "" ∧ 0 < i.estimateEffort
  post := fun i o =>
    o.upgradedSystem = i.currentCapabilities ++ " (upgraded)" ∧
    (o.actualEffort = i.estimateEffort ∧ o.actualResources = i.estimateResources) ∨
    (o.actualEffort > i.estimateEffort ∧ o.actualResources > i.estimateResources)

example : Spec.pre { currentCapabilities := "Feature A, Feature B", estimateEffort := 10, estimateResources := "2 engineers, 5 days" } ∧
          Spec.post { currentCapabilities := "Feature A, Feature B", estimateEffort := 10, estimateResources := "2 engineers, 5 days" }
                    { upgradedSystem := "Feature A, Feature B (upgraded)", actualEffort := 10, actualResources := "2 engineers, 5 days" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  upgradedSystem : String
  actualEffort  : Nat
  actualResources : String
  deriving DecidableEq, Repr

def UpgradeSystemContract : Contract Input Mid where
  pre  := fun i => i.currentCapabilities ≠ "" ∧ 0 < i.estimateEffort
  post := fun i m => m.upgradedSystem = i.currentCapabilities ++ " (upgraded)" ∧
                     m.actualEffort = i.estimateEffort ∧
                     m.actualResources = i.estimateResources

def CalculateActualsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.upgradedSystem = m.upgradedSystem ∧
                     o.actualEffort = m.actualEffort ∧
                     o.actualResources = m.actualResources ∧
                     (o.actualEffort = m.actualEffort ∧ o.actualResources = m.actualResources) ∨
                     (o.actualEffort > m.actualEffort ∧ o.actualResources > m.actualResources)

theorem po1 : Contract.Compatible UpgradeSystemContract CalculateActualsContract := by
  discharge_po1 [UpgradeSystemContract, CalculateActualsContract, Spec]

theorem po2 : Contract.Refines (UpgradeSystemContract.seq CalculateActualsContract) Spec := by
  discharge_po2 [UpgradeSystemContract, CalculateActualsContract, Spec]

-- L2 UpgradeSystemContract (success=True)

def UpgradeSystemContractImpl (x : Input) : Mid :=
  { upgradedSystem := x.currentCapabilities ++ " (upgraded)",
    actualEffort := x.estimateEffort,
    actualResources := x.estimateResources }

theorem UpgradeSystemContractImpl_ok : UpgradeSystemContract.Satisfies UpgradeSystemContractImpl := by
  discharge_po3 [UpgradeSystemContract, UpgradeSystemContractImpl]

-- L2 CalculateActualsContract (success=True)

def CalculateActualsContractImpl (x : Mid) : Output :=
  { upgradedSystem := x.upgradedSystem,
    actualEffort := x.actualEffort,
    actualResources := x.actualResources }

theorem CalculateActualsContractImpl_ok : CalculateActualsContract.Satisfies CalculateActualsContractImpl := by
  discharge_po3 [CalculateActualsContract, CalculateActualsContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (CalculateActualsContractImpl ∘ UpgradeSystemContractImpl) :=
  Contract.system_sound po1 po2 UpgradeSystemContractImpl_ok CalculateActualsContractImpl_ok
