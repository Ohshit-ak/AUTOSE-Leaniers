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
  pre  := fun i => i.currentCapabilities ≠ "" ∧ i.estimateEffort > 0
  post := fun i o =>
    o.upgradedSystem = i.currentCapabilities ++ " (upgraded)" ∧
    o.actualEffort ≥ i.estimateEffort ∧
    o.actualResources = i.estimateResources

example : Spec.pre { currentCapabilities := "Basic features", estimateEffort := 10,
                     estimateResources := "1 engineer, 2 weeks" } ∧
          Spec.post { currentCapabilities := "Basic features", estimateEffort := 10,
                      estimateResources := "1 engineer, 2 weeks" }
                    { upgradedSystem := "Basic features (upgraded)", actualEffort := 12,
                      actualResources := "1 engineer, 2 weeks" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { upgradedSystem := x.currentCapabilities ++ " (upgraded)",
    actualEffort := x.estimateEffort + 1,
    actualResources := x.estimateResources }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
