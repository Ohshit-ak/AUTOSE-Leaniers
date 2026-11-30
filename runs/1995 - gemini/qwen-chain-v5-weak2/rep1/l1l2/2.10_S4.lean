import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.

-- L0 spec

structure Input where
  criticalResource : String
  usingCount      : Nat
  maxUses         : Nat
  deriving DecidableEq, Repr

structure Output where
  criticalResource : String
  usingCount      : Nat
  maxUses         : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.maxUses
  post := fun i o => o.criticalResource = i.criticalResource ∧
                     o.usingCount = i.usingCount + 1 ∧
                     o.maxUses = i.maxUses ∧
                     (o.usingCount ≤ i.maxUses → o.criticalResource = i.criticalResource)

example : Spec.pre { criticalResource := "database", usingCount := 2, maxUses := 5 } ∧
          Spec.post { criticalResource := "database", usingCount := 2, maxUses := 5 }
                    { criticalResource := "database", usingCount := 3, maxUses := 5 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  usingCount : Nat
  criticalResource : String
  maxUses : Nat
  deriving DecidableEq, Repr

def ComputeUsingCountContract : Contract Input Mid where
  pre  := fun i => 0 < i.maxUses
  post := fun i m => (m.usingCount = i.usingCount + 1) ∧ m.criticalResource = i.criticalResource ∧ m.maxUses = i.maxUses

def UpdateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.criticalResource = m.criticalResource ∧
                     o.usingCount = m.usingCount ∧
                     o.maxUses = m.maxUses ∧
                     (o.usingCount ≤ m.maxUses → o.criticalResource = m.criticalResource)



theorem po1 : Contract.Compatible ComputeUsingCountContract UpdateOutputContract := by
  discharge_po1 [ComputeUsingCountContract, UpdateOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeUsingCountContract.seq UpdateOutputContract) Spec := by
  discharge_po2 [ComputeUsingCountContract, UpdateOutputContract, Spec]

-- L2 ComputeUsingCountContract (success=True)

def ComputeUsingCountContractImpl (x : Input) : Mid :=
  { usingCount := x.usingCount + 1,
    criticalResource := x.criticalResource,
    maxUses := x.maxUses }

theorem ComputeUsingCountContractImpl_ok : ComputeUsingCountContract.Satisfies ComputeUsingCountContractImpl := by
  discharge_po3 [ComputeUsingCountContract, ComputeUsingCountContractImpl]

-- L2 UpdateOutputContract (success=True)

def UpdateOutputContractImpl (x : Mid) : Output :=
  { criticalResource := x.criticalResource,
    usingCount := x.usingCount,
    maxUses := x.maxUses }

theorem UpdateOutputContractImpl_ok : UpdateOutputContract.Satisfies UpdateOutputContractImpl := by
  discharge_po3 [UpdateOutputContract, UpdateOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (UpdateOutputContractImpl ∘ ComputeUsingCountContractImpl) :=
  Contract.system_sound po1 po2 ComputeUsingCountContractImpl_ok UpdateOutputContractImpl_ok
