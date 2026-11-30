import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.

-- L0 spec

structure Input where
  declaration : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declaration ≠ ""
  post := fun i o => (o.accepted = true ↔ i.declaration = "I declare that I am suitable for this tender") ∧
                     (o.accepted = false → o.message = "Invalid declaration")

example : Spec.pre { declaration := "I declare that I am suitable for this tender" } ∧
          Spec.post { declaration := "I declare that I am suitable for this tender" }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  accepted : Bool
  deriving DecidableEq, Repr

def ComputeAcceptanceContract : Contract Input Mid where
  pre  := fun i => i.declaration ≠ ""
  post := fun i m => m.accepted = (i.declaration = "I declare that I am suitable for this tender")

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.accepted = true ↔ m.accepted) ∧
                     (o.accepted = false → o.message = "Invalid declaration")

theorem po1 : Contract.Compatible ComputeAcceptanceContract FormatMessageContract := by
  discharge_po1 [ComputeAcceptanceContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (ComputeAcceptanceContract.seq FormatMessageContract) Spec := by
  discharge_po2 [ComputeAcceptanceContract, FormatMessageContract, Spec]

-- L2 ComputeAcceptanceContract (success=True)

def ComputeAcceptanceContractImpl (x : Input) : Mid :=
  { accepted := x.declaration = "I declare that I am suitable for this tender" }

theorem ComputeAcceptanceContractImpl_ok : ComputeAcceptanceContract.Satisfies ComputeAcceptanceContractImpl := by
  discharge_po3 [ComputeAcceptanceContract, ComputeAcceptanceContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { accepted := decide (x.accepted),
    message := if x.accepted then "" else "Invalid declaration" }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ ComputeAcceptanceContractImpl) :=
  Contract.system_sound po1 po2 ComputeAcceptanceContractImpl_ok FormatMessageContractImpl_ok
