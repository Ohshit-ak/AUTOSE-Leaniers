import ContractForge
open ContractForge

-- 4.2.4.2/I3: Recovery In addition to start-up procedures, there must be well-defined recovery procedures for any subsystem that has become inoperative. Command retries must be included in the system for most common timeouts or noresponse conditions. These retries should occur automatically in the command handling to avoid unnecessary error conditions.

-- L0 spec

structure Input where
  retries : Nat
  timeout : Nat
  deriving DecidableEq, Repr

structure Output where
  retries : Nat
  timeout : Nat
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.retries ∧ 0 < i.timeout
  post := fun i o => (o.succeeded = true ↔
    (o.retries = i.retries - 1 ∧ o.timeout = i.timeout) ∨
    (o.retries = i.retries ∧ o.timeout = i.timeout - 1)) ∧
    o.retries ≤ i.retries ∧ o.timeout ≤ i.timeout

example : Spec.pre { retries := 3, timeout := 5 } ∧ Spec.post { retries := 3, timeout := 5 } { retries := 2, timeout := 5, succeeded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  retries : Nat
  timeout : Nat
  deriving DecidableEq, Repr

def ComputeIntermediateContract : Contract Input Mid where
  pre  := fun i => 0 < i.retries ∧ 0 < i.timeout
  post := fun i m => (m.retries = i.retries - 1 ∧ m.timeout = i.timeout) ∨
                     (m.retries = i.retries ∧ m.timeout = i.timeout - 1) ∧
                     m.retries ≤ i.retries ∧ m.timeout ≤ i.timeout

def FinalizeContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.succeeded = true ∧
                     (o.retries = m.retries ∧ o.timeout = m.timeout)

theorem po1 : Contract.Compatible ComputeIntermediateContract FinalizeContract := by
  discharge_po1 [ComputeIntermediateContract, FinalizeContract, Spec]

theorem po2 : Contract.Refines (ComputeIntermediateContract.seq FinalizeContract) Spec := by
  discharge_po2 [ComputeIntermediateContract, FinalizeContract, Spec]

-- L2 ComputeIntermediateContract (success=True)

def ComputeIntermediateContractImpl (x : Input) : Mid :=
  { retries := x.retries - 1, timeout := x.timeout }

theorem ComputeIntermediateContractImpl_ok : ComputeIntermediateContract.Satisfies ComputeIntermediateContractImpl := by
  discharge_po3 [ComputeIntermediateContract, ComputeIntermediateContractImpl]

-- L2 FinalizeContract (success=True)

def FinalizeContractImpl (x : Mid) : Output :=
  { retries := x.retries,
    timeout := x.timeout,
    succeeded := true }

theorem FinalizeContractImpl_ok : FinalizeContract.Satisfies FinalizeContractImpl := by
  discharge_po3 [FinalizeContract, FinalizeContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FinalizeContractImpl ∘ ComputeIntermediateContractImpl) :=
  Contract.system_sound po1 po2 ComputeIntermediateContractImpl_ok FinalizeContractImpl_ok
