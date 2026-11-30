import ContractForge
open ContractForge

-- 4.2.3.6b: The train shall, as a minimum, be supervised to a ceiling speed; the supervised speed shall not be shown on the DMI unless selected by the driver.

-- L0 spec

structure Input where
  ceilingSpeed : Nat
  showSupervisedSpeed : Bool
  deriving DecidableEq, Repr

structure Output where
  supervisedSpeed : Nat
  showing        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.ceilingSpeed
  post := fun i o => (o.supervisedSpeed ≤ i.ceilingSpeed) ∧
                     (o.showing = true ↔ i.showSupervisedSpeed) ∧
                     (o.showing = false → o.supervisedSpeed = 0)

example : Spec.pre { ceilingSpeed := 60, showSupervisedSpeed := false } ∧ Spec.post { ceilingSpeed := 60, showSupervisedSpeed := false } { supervisedSpeed := 0, showing := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  supervisedSpeed : Nat
  deriving DecidableEq, Repr

def ComputeSupervisedSpeedContract : Contract Input Mid where
  pre  := fun i => 0 < i.ceilingSpeed
  post := fun i m => m.supervisedSpeed ≤ i.ceilingSpeed ∧
                     (m.supervisedSpeed = 0 ↔ i.showSupervisedSpeed = false)

def ApplySupervisionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.supervisedSpeed = m.supervisedSpeed ∧
                     (o.showing = true ↔ m.supervisedSpeed > 0)

theorem po1 : Contract.Compatible ComputeSupervisedSpeedContract ApplySupervisionContract := by
  discharge_po1 [ComputeSupervisedSpeedContract, ApplySupervisionContract, Spec]

theorem po2 : Contract.Refines (ComputeSupervisedSpeedContract.seq ApplySupervisionContract) Spec := by
  discharge_po2 [ComputeSupervisedSpeedContract, ApplySupervisionContract, Spec]

-- L2 ComputeSupervisedSpeedContract (success=True)

def ComputeSupervisedSpeedContractImpl (x : Input) : Mid :=
  { supervisedSpeed := if x.showSupervisedSpeed = false then 0 else x.ceilingSpeed }

theorem ComputeSupervisedSpeedContractImpl_ok : ComputeSupervisedSpeedContract.Satisfies ComputeSupervisedSpeedContractImpl := by
  discharge_po3 [ComputeSupervisedSpeedContract, ComputeSupervisedSpeedContractImpl]

-- L2 ApplySupervisionContract (success=True)

def ApplySupervisionContractImpl (x : Mid) : Output :=
  { supervisedSpeed := x.supervisedSpeed,
    showing := decide (x.supervisedSpeed > 0) }

theorem ApplySupervisionContractImpl_ok : ApplySupervisionContract.Satisfies ApplySupervisionContractImpl := by
  discharge_po3 [ApplySupervisionContract, ApplySupervisionContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ApplySupervisionContractImpl ∘ ComputeSupervisedSpeedContractImpl) :=
  Contract.system_sound po1 po2 ComputeSupervisedSpeedContractImpl_ok ApplySupervisionContractImpl_ok
