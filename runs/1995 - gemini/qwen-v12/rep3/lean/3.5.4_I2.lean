import ContractForge
open ContractForge

-- 3.5.4/I2: The method of upgrading the system to add capabilities and performance. Areas where upgrades are anticipated should be identified with an estimate of the required effort and resources.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  currentCapabilities : Nat
  currentPerformance  : Nat
  areasForUpgrade     : List String
  estimatedEffort    : List Nat
  estimatedResources : List Nat
  deriving DecidableEq, Repr

structure Output where
  upgradedCapabilities : Nat
  upgradedPerformance  : Nat
  areasUpgraded        : List String
  estimatedEffort     : List Nat
  estimatedResources  : List Nat
  deriving DecidableEq, Repr

-- IMPL: Upgrade system method

def Spec : Contract Input Output where
  pre  := fun i => i.currentPerformance > 0 ∧
                  i.areasForUpgrade.Nodup ∧ i.estimatedEffort.Nodup ∧
                  i.estimatedResources.Nodup
  post := fun i o => o.upgradedCapabilities = i.currentCapabilities + 1 ∧
                     o.upgradedPerformance = i.currentPerformance + 1 ∧
                     o.areasUpgraded = i.areasForUpgrade ∧
                     o.estimatedEffort = i.estimatedEffort ∧
                     o.estimatedResources = i.estimatedResources

example : Spec.pre { currentCapabilities := 5, currentPerformance := 7,
                     areasForUpgrade := ["network", "storage"],
                     estimatedEffort := [10, 15], estimatedResources := [20, 25] } ∧
          Spec.post { currentCapabilities := 5, currentPerformance := 7,
                      areasForUpgrade := ["network", "storage"],
                      estimatedEffort := [10, 15], estimatedResources := [20, 25] }
                    { upgradedCapabilities := 6, upgradedPerformance := 8,
                      areasUpgraded := ["network", "storage"],
                      estimatedEffort := [10, 15], estimatedResources := [20, 25] } := by
  unfold Spec; decide
