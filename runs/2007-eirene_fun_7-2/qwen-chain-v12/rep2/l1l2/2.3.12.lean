import ContractForge
open ContractForge

-- 2.3.12: 2.3.12 Where fax functionality is provided, it shall be possible to interrupt the fax to make or receive a high priority voice or data call. (M) Train control applications

-- L0 spec

structure Input where
  faxInterrupted : Bool
  voiceCallPriority : Nat
  dataCallPriority : Nat
  deriving DecidableEq, Repr

structure Output where
  faxInterrupted : Bool
  voiceCallInProgress : Bool
  dataCallInProgress : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.faxInterrupted = true
  post := fun i o => (o.voiceCallInProgress = true ↔ i.voiceCallPriority > 0) ∧
                     (o.dataCallInProgress = true ↔ i.dataCallPriority > 0) ∧
                     (o.faxInterrupted = true ↔ o.voiceCallInProgress ∨ o.dataCallInProgress)

example : Spec.pre { faxInterrupted := true, voiceCallPriority := 5, dataCallPriority := 3 } ∧ Spec.post { faxInterrupted := true, voiceCallPriority := 5, dataCallPriority := 3 } { faxInterrupted := true, voiceCallInProgress := true, dataCallInProgress := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  voiceCallInProgress : Bool
  dataCallInProgress : Bool
  deriving DecidableEq, Repr

def ComputeCallsContract : Contract Input Mid where
  pre  := fun i => i.faxInterrupted = true
  post := fun i m => (m.voiceCallInProgress = true ↔ i.voiceCallPriority > 0) ∧
                     (m.dataCallInProgress = true ↔ i.dataCallPriority > 0)

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.voiceCallInProgress = m.voiceCallInProgress) ∧
                     (o.dataCallInProgress = m.dataCallInProgress) ∧
                     (o.faxInterrupted = true ↔ m.voiceCallInProgress ∨ m.dataCallInProgress)

theorem po1 : Contract.Compatible ComputeCallsContract FinalizeOutputContract := by
  discharge_po1 [ComputeCallsContract, FinalizeOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeCallsContract.seq FinalizeOutputContract) Spec := by
  discharge_po2 [ComputeCallsContract, FinalizeOutputContract, Spec]

-- L2 ComputeCallsContract (success=True)

def ComputeCallsContractImpl (x : Input) : Mid :=
  { voiceCallInProgress := decide (x.voiceCallPriority > 0),
    dataCallInProgress := decide (x.dataCallPriority > 0) }

theorem ComputeCallsContractImpl_ok : ComputeCallsContract.Satisfies ComputeCallsContractImpl := by
  discharge_po3 [ComputeCallsContract, ComputeCallsContractImpl]

-- L2 FinalizeOutputContract (success=True)

def FinalizeOutputContractImpl (x : Mid) : Output :=
  { faxInterrupted := decide (x.voiceCallInProgress ∨ x.dataCallInProgress),
    voiceCallInProgress := x.voiceCallInProgress,
    dataCallInProgress := x.dataCallInProgress }

theorem FinalizeOutputContractImpl_ok : FinalizeOutputContract.Satisfies FinalizeOutputContractImpl := by
  discharge_po3 [FinalizeOutputContract, FinalizeOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FinalizeOutputContractImpl ∘ ComputeCallsContractImpl) :=
  Contract.system_sound po1 po2 ComputeCallsContractImpl_ok FinalizeOutputContractImpl_ok
