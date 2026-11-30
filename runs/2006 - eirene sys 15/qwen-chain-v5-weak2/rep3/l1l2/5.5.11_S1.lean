import ContractForge
open ContractForge

-- 5.5.11/S1: Stored number access shall be provided to initiate the following calls: (M)

-- L0 spec

structure Input where
  storedNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callType      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.storedNumbers ≠ []
  post := fun i o => (o.callInitiated = true ↔ ∃ s ∈ i.storedNumbers, s = "M") ∧
                     (o.callInitiated = false → o.callType = "Other")

example : Spec.pre { storedNumbers := ["M", "123"] } ∧
          Spec.post { storedNumbers := ["M", "123"] }
                    { callInitiated := true, callType := "M" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  callInitiated : Bool
  callType      : String
  deriving DecidableEq, Repr

def InitiateCallContract : Contract Input Mid where
  pre  := fun i => i.storedNumbers ≠ []
  post := fun i m => m.callInitiated = true ↔ ∃ s ∈ i.storedNumbers, s = "M"

def DetermineCallTypeContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.callInitiated = false → o.callType = "Other")
                     ∧ (o.callInitiated = m.callInitiated)

theorem po1 : Contract.Compatible InitiateCallContract DetermineCallTypeContract := by
  discharge_po1 [InitiateCallContract, DetermineCallTypeContract, Spec]

theorem po2 : Contract.Refines (InitiateCallContract.seq DetermineCallTypeContract) Spec := by
  discharge_po2 [InitiateCallContract, DetermineCallTypeContract, Spec]

-- L2 InitiateCallContract (success=True)

def InitiateCallContractImpl (x : Input) : Mid :=
  { callInitiated := decide (∃ s ∈ x.storedNumbers, s = "M"),
    callType := "" }

theorem InitiateCallContractImpl_ok : InitiateCallContract.Satisfies InitiateCallContractImpl := by
  discharge_po3 [InitiateCallContract, InitiateCallContractImpl]

-- L2 DetermineCallTypeContract (success=True)

def DetermineCallTypeContractImpl (x : Mid) : Output :=
  { callInitiated := x.callInitiated,
    callType := if x.callInitiated = false then "Other" else "M" }

theorem DetermineCallTypeContractImpl_ok : DetermineCallTypeContract.Satisfies DetermineCallTypeContractImpl := by
  discharge_po3 [DetermineCallTypeContract, DetermineCallTypeContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineCallTypeContractImpl ∘ InitiateCallContractImpl) :=
  Contract.system_sound po1 po2 InitiateCallContractImpl_ok DetermineCallTypeContractImpl_ok
