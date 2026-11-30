import ContractForge
open ContractForge

-- 3.1.4.1.3/S1: The THEMAS system shall compare the reported temperature value to the temperature setting and detect when the temperature value exceeds the specified limits.

-- L0 spec

structure Input where
  reportedTemp : Nat
  tempSetting  : Nat
  tempLimit    : Nat
  deriving DecidableEq, Repr

structure Output where
  exceedsLimit : Bool
  status       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reportedTemp ≠ 0 ∧ i.tempSetting ≠ 0 ∧ i.tempLimit ≠ 0
  post := fun i o => (o.exceedsLimit = true ↔ i.reportedTemp > i.tempLimit) ∧
                     (o.status = "Within Limits" ↔ o.exceedsLimit = false)

example : Spec.pre { reportedTemp := 35, tempSetting := 30, tempLimit := 40 } ∧ Spec.post { reportedTemp := 35, tempSetting := 30, tempLimit := 40 } { exceedsLimit := false, status := "Within Limits" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  exceedsLimit : Bool
  deriving DecidableEq, Repr

def ComputeExceedsLimitContract : Contract Input Mid where
  pre  := fun i => i.reportedTemp ≠ 0 ∧ i.tempSetting ≠ 0 ∧ i.tempLimit ≠ 0
  post := fun i m => m.exceedsLimit = (i.reportedTemp > i.tempLimit)

def DetermineStatusContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.status = "Within Limits" ↔ m.exceedsLimit = false) ∧
                     (o.exceedsLimit = m.exceedsLimit)

theorem po1 : Contract.Compatible ComputeExceedsLimitContract DetermineStatusContract := by
  discharge_po1 [ComputeExceedsLimitContract, DetermineStatusContract, Spec]

theorem po2 : Contract.Refines (ComputeExceedsLimitContract.seq DetermineStatusContract) Spec := by
  discharge_po2 [ComputeExceedsLimitContract, DetermineStatusContract, Spec]

-- L2 ComputeExceedsLimitContract (success=True)

def ComputeExceedsLimitContractImpl (x : Input) : Mid :=
  { exceedsLimit := x.reportedTemp > x.tempLimit }

theorem ComputeExceedsLimitContractImpl_ok : ComputeExceedsLimitContract.Satisfies ComputeExceedsLimitContractImpl := by
  discharge_po3 [ComputeExceedsLimitContract, ComputeExceedsLimitContractImpl]

-- L2 DetermineStatusContract (success=True)

def DetermineStatusContractImpl (x : Mid) : Output :=
  { exceedsLimit := x.exceedsLimit,
    status := if x.exceedsLimit = false then "Within Limits" else "Exceeds Limits" }

theorem DetermineStatusContractImpl_ok : DetermineStatusContract.Satisfies DetermineStatusContractImpl := by
  discharge_po3 [DetermineStatusContract, DetermineStatusContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineStatusContractImpl ∘ ComputeExceedsLimitContractImpl) :=
  Contract.system_sound po1 po2 ComputeExceedsLimitContractImpl_ok DetermineStatusContractImpl_ok
