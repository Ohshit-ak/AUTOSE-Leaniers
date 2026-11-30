import ContractForge
open ContractForge

-- 11.3.12/S1: The result of the deregistration procedure shall be sent back to the mobile.

-- L0 spec

structure Input where
  mobileId : Nat
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.success = true ↔ i.mobileId < 100) ∧
                     (o.success = false → o.message = "Invalid mobile ID")

example : Spec.pre { mobileId := 50 } ∧
          Spec.post { mobileId := 50 }
                    { success := true, message := "" } := by
  unfold Spec; decide

example : Spec.pre { mobileId := 150 } ∧
          Spec.post { mobileId := 150 }
                    { success := false, message := "Invalid mobile ID" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  success : Bool
  deriving DecidableEq, Repr

def ComputeSuccessContract : Contract Input Mid where
  pre  := fun i => true
  post := fun i m => m.success = (i.mobileId < 100)

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.success = true ↔ m.success) ∧
                     (o.success = false → o.message = "Invalid mobile ID")

theorem po1 : Contract.Compatible ComputeSuccessContract FormatMessageContract := by
  discharge_po1 [ComputeSuccessContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (ComputeSuccessContract.seq FormatMessageContract) Spec := by
  discharge_po2 [ComputeSuccessContract, FormatMessageContract, Spec]

-- L2 ComputeSuccessContract (success=True)

def ComputeSuccessContractImpl (x : Input) : Mid :=
  { success := x.mobileId < 100 }

theorem ComputeSuccessContractImpl_ok : ComputeSuccessContract.Satisfies ComputeSuccessContractImpl := by
  discharge_po3 [ComputeSuccessContract, ComputeSuccessContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { success := decide (x.success),
    message := if x.success then "" else "Invalid mobile ID" }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ ComputeSuccessContractImpl) :=
  Contract.system_sound po1 po2 ComputeSuccessContractImpl_ok FormatMessageContractImpl_ok
