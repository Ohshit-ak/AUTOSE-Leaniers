import ContractForge
open ContractForge

-- 2.3.1.6/S1: Systems supporting OM should track the changes made to the status of case records as a result of changes in the case definition.

-- L0 spec

structure CaseRecord where
  status : String
  changes : List String
  deriving DecidableEq, Repr

structure Input where
  status : String
  changes : List String
  deriving DecidableEq, Repr

structure Output where
  newStatus : String
  newChanges : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status ≠ ""
  post := fun i o => o.newStatus = i.status ∧
                     o.newChanges = i.changes ++ [i.status] ∧
                     (o.newStatus ≠ i.status → o.newChanges.length = i.changes.length + 1)

example : Spec.pre { status := "active", changes := ["closed", "reopened"] } ∧
          Spec.post { status := "active", changes := ["closed", "reopened"] }
                     { newStatus := "active", newChanges := ["closed", "reopened", "active"] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  newChanges : List String
  newStatus  : String
  deriving DecidableEq, Repr

def ComputeNewChangesContract : Contract Input Mid where
  pre  := fun i => i.status ≠ ""
  post := fun i m => m.newChanges = i.changes ++ [i.status] ∧ m.newStatus = i.status

def ApplyNewStatusContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.newStatus = m.newStatus ∧
                     o.newChanges = m.newChanges ∧
                     (o.newStatus ≠ m.newStatus → o.newChanges.length = m.newChanges.length + 1)

theorem po1 : Contract.Compatible ComputeNewChangesContract ApplyNewStatusContract := by
  discharge_po1 [ComputeNewChangesContract, ApplyNewStatusContract, Spec]

theorem po2 : Contract.Refines (ComputeNewChangesContract.seq ApplyNewStatusContract) Spec := by
  discharge_po2 [ComputeNewChangesContract, ApplyNewStatusContract, Spec]

-- L2 ComputeNewChangesContract (success=True)

def ComputeNewChangesContractImpl (x : Input) : Mid :=
  { newChanges := x.changes ++ [x.status],
    newStatus := x.status }

theorem ComputeNewChangesContractImpl_ok : ComputeNewChangesContract.Satisfies ComputeNewChangesContractImpl := by
  discharge_po3 [ComputeNewChangesContract, ComputeNewChangesContractImpl]

-- L2 ApplyNewStatusContract (success=True)

def ApplyNewStatusContractImpl (x : Mid) : Output :=
  { newStatus := x.newStatus,
    newChanges := x.newChanges }

theorem ApplyNewStatusContractImpl_ok : ApplyNewStatusContract.Satisfies ApplyNewStatusContractImpl := by
  discharge_po3 [ApplyNewStatusContract, ApplyNewStatusContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ApplyNewStatusContractImpl ∘ ComputeNewChangesContractImpl) :=
  Contract.system_sound po1 po2 ComputeNewChangesContractImpl_ok ApplyNewStatusContractImpl_ok
