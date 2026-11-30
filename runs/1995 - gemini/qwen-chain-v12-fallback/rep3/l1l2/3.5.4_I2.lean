import ContractForge
open ContractForge

-- 3.5.4/I2: The method of upgrading the system to add capabilities and performance. Areas where upgrades are anticipated should be identified with an estimate of the required effort and resources.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { upgradedCapabilities := x.currentCapabilities + 1,
    upgradedPerformance := x.currentPerformance + 1,
    areasUpgraded := x.areasForUpgrade,
    estimatedEffort := x.estimatedEffort,
    estimatedResources := x.estimatedResources }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
