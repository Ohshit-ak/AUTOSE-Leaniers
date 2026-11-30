import ContractForge
open ContractForge

-- 3.5.4/I2: The method of upgrading the system to add capabilities and performance. Areas where upgrades are anticipated should be identified with an estimate of the required effort and resources.
-- compiles: True · rejects_bad_example: True · checked: True

structure UpgradePlan where
  areas : List String
  effortEstimate : Nat
  resourceEstimate : Nat
  deriving DecidableEq, Repr

structure Input where
  currentCapabilities : List String
  targetCapabilities : List String
  currentPerformance : Nat
  targetPerformance : Nat
  deriving DecidableEq, Repr

structure Output where
  upgradePlan : UpgradePlan
  newCapabilities : List String
  newPerformance : Nat
  deriving DecidableEq, Repr

-- The upgrade plan identifies areas where upgrades are needed.
-- The effort and resource estimates are provided.
-- The new capabilities and performance are derived from the current and target states.
def Spec : Contract Input Output where
  pre  := fun i => i.targetCapabilities.Nodup ∧ i.targetPerformance > i.currentPerformance
  post := fun i o =>
    o.upgradePlan.areas.Nodup ∧
    o.upgradePlan.effortEstimate > 0 ∧
    o.upgradePlan.resourceEstimate > 0 ∧
    o.newCapabilities = i.currentCapabilities ++ i.targetCapabilities.filter (fun c => ¬(c ∈ i.currentCapabilities)) ∧
    o.newPerformance = i.currentPerformance + (i.targetPerformance - i.currentPerformance)

example : Spec.pre { currentCapabilities := ["cap1", "cap2"], targetCapabilities := ["cap1", "cap3"], currentPerformance := 80, targetPerformance := 90 } ∧
          Spec.post { currentCapabilities := ["cap1", "cap2"], targetCapabilities := ["cap1", "cap3"], currentPerformance := 80, targetPerformance := 90 }
                    { upgradePlan := { areas := ["cap2", "cap3"], effortEstimate := 50, resourceEstimate := 100 }, newCapabilities := ["cap1", "cap2", "cap3"], newPerformance := 90 } := by
  unfold Spec; decide
