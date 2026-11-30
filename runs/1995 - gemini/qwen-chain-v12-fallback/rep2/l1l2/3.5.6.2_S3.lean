import ContractForge
open ContractForge

-- 3.5.6.2/S3: Subsystems must be able to detect such danger and report it appropriately.

-- L0 spec

structure Input where
  subsystemStatus : String
  dangerDetected  : Bool
  deriving DecidableEq, Repr

structure Output where
  reportGenerated : Bool
  dangerLevel     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystemStatus ≠ "" ∧ i.dangerDetected = true
  post := fun i o => o.reportGenerated = true ∧
                     (o.dangerLevel = 1 ↔ i.dangerDetected = true) ∧
                     (o.dangerLevel > 1 ↔ i.dangerDetected = true ∧ i.subsystemStatus = "critical")

example : Spec.pre { subsystemStatus := "a", dangerDetected := true } ∧ Spec.post { subsystemStatus := "a", dangerDetected := true } { reportGenerated := true, dangerLevel := 1 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { reportGenerated := true,
    dangerLevel := if x.dangerDetected = true then 1 else if x.subsystemStatus = "critical" then 2 else 0 }
