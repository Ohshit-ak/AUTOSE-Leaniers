import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.

-- L0 spec

structure Input where
  declaration : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  reason   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declaration ≠ ""
  post := fun i o => (o.accepted = true ↔ i.declaration = "I declare under penalty of perjury that I am suitable.") ∧
                     (o.accepted = false → o.reason = some "The declaration did not match the required format.")

example : Spec.pre { declaration := "I declare under penalty of perjury that I am suitable." } ∧
          Spec.post { declaration := "I declare under penalty of perjury that I am suitable." }
                    { accepted := true, reason := none } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  accepted : Bool
  reason   : Option String
  deriving DecidableEq, Repr

def ComputeResultContract : Contract Input Mid where
  pre  := fun i => i.declaration ≠ ""
  post := fun i m => m.accepted = true ↔ i.declaration = "I declare under penalty of perjury that I am suitable."

def FormatCheckContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.accepted = false → o.reason = some "The declaration did not match the required format.") ∧
                     (o.accepted = true ↔ m.accepted = true)

theorem po1 : Contract.Compatible ComputeResultContract FormatCheckContract := by
  discharge_po1 [ComputeResultContract, FormatCheckContract, Spec]

theorem po2 : Contract.Refines (ComputeResultContract.seq FormatCheckContract) Spec := by
  discharge_po2 [ComputeResultContract, FormatCheckContract, Spec]

-- L2 ComputeResultContract (success=True)

def ComputeResultContractImpl (x : Input) : Mid :=
  { accepted := decide (x.declaration = "I declare under penalty of perjury that I am suitable."),
    reason := none }

theorem ComputeResultContractImpl_ok : ComputeResultContract.Satisfies ComputeResultContractImpl := by
  discharge_po3 [ComputeResultContract, ComputeResultContractImpl]

-- L2 FormatCheckContract (success=True)

def FormatCheckContractImpl (x : Mid) : Output :=
  { accepted := decide (x.accepted = true),
    reason := if x.accepted = true then none else some "The declaration did not match the required format." }

theorem FormatCheckContractImpl_ok : FormatCheckContract.Satisfies FormatCheckContractImpl := by
  discharge_po3 [FormatCheckContract, FormatCheckContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatCheckContractImpl ∘ ComputeResultContractImpl) :=
  Contract.system_sound po1 po2 ComputeResultContractImpl_ok FormatCheckContractImpl_ok
