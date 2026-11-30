import ContractForge
open ContractForge

-- 3.11.4/I4: TCM denotes Total Corrective Maintenance

-- L0 spec

structure Input where
  failedAttempts : Nat
  totalMaintenance : Nat
  deriving DecidableEq, Repr

structure Output where
  succeeded : Bool
  newAttempts : Nat
  totalMaintenance : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < i.totalMaintenance
  post := fun i o => (o.succeeded = true ↔ i.failedAttempts + 1 < i.totalMaintenance) ∧
                     (o.succeeded = false → o.newAttempts = i.failedAttempts + 1) ∧
                     o.totalMaintenance = i.totalMaintenance

example : Spec.pre { failedAttempts := 3, totalMaintenance := 10 } ∧
          Spec.post { failedAttempts := 3, totalMaintenance := 10 }
                    { succeeded := true, newAttempts := 4, totalMaintenance := 10 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  intermediateResult : Nat
  totalMaintenance : Nat
  deriving DecidableEq, Repr

def ComputeIntermediateResultContract : Contract Input Mid where
  pre  := fun i => i.failedAttempts < i.totalMaintenance
  post := fun i m => (m.intermediateResult = i.failedAttempts + 1) ∧ (m.totalMaintenance = i.totalMaintenance)

def DetermineSucceededContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => (o.succeeded = true ↔ m.intermediateResult < m.totalMaintenance) ∧
                     (o.succeeded = false → o.newAttempts = m.intermediateResult) ∧
                     o.totalMaintenance = m.totalMaintenance

theorem po1 : Contract.Compatible ComputeIntermediateResultContract DetermineSucceededContract := by
  discharge_po1 [ComputeIntermediateResultContract, DetermineSucceededContract, Spec]

theorem po2 : Contract.Refines (ComputeIntermediateResultContract.seq DetermineSucceededContract) Spec := by
  discharge_po2 [ComputeIntermediateResultContract, DetermineSucceededContract, Spec]

-- L2 ComputeIntermediateResultContract (success=True)

def ComputeIntermediateResultContractImpl (x : Input) : Mid :=
  { intermediateResult := x.failedAttempts + 1,
    totalMaintenance := x.totalMaintenance }

theorem ComputeIntermediateResultContractImpl_ok : ComputeIntermediateResultContract.Satisfies ComputeIntermediateResultContractImpl := by
  discharge_po3 [ComputeIntermediateResultContract, ComputeIntermediateResultContractImpl]

-- L2 DetermineSucceededContract (success=True)

def DetermineSucceededContractImpl (x : Mid) : Output :=
  { succeeded := decide (x.intermediateResult < x.totalMaintenance),
    newAttempts := if x.intermediateResult < x.totalMaintenance then x.totalMaintenance else x.intermediateResult,
    totalMaintenance := x.totalMaintenance }

theorem DetermineSucceededContractImpl_ok : DetermineSucceededContract.Satisfies DetermineSucceededContractImpl := by
  discharge_po3 [DetermineSucceededContract, DetermineSucceededContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineSucceededContractImpl ∘ ComputeIntermediateResultContractImpl) :=
  Contract.system_sound po1 po2 ComputeIntermediateResultContractImpl_ok DetermineSucceededContractImpl_ok
