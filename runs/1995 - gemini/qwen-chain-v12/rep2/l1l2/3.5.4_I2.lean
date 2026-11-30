import ContractForge
open ContractForge

-- 3.5.4/I2: The method of upgrading the system to add capabilities and performance. Areas where upgrades are anticipated should be identified with an estimate of the required effort and resources.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { upgradePlan := { areas := x.targetCapabilities.filter (fun c => ¬(c ∈ x.currentCapabilities)), effortEstimate := 1, resourceEstimate := 1 },
    newCapabilities := x.currentCapabilities ++ x.targetCapabilities.filter (fun c => ¬(c ∈ x.currentCapabilities)),
    newPerformance := x.currentPerformance + (x.targetPerformance - x.currentPerformance) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
