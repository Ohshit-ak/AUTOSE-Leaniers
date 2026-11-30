import ContractForge
open ContractForge

-- 3.4.2.8/S8: Requirement The PEPPOL infrastructure SHOULD have the capability to submit a bid which contains a VCD.

-- L0 spec

structure Input where
  bid : String
  vcd : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.bid ≠ "" ∧ i.vcd ≠ ""
  post := fun i o => (o.success = true ↔ i.bid ≠ "" ∧ i.vcd ≠ "") ∧
                     (o.success = false → o.message = "VCD submission failed")

example : Spec.pre { bid := "12345", vcd := "VCD123" } ∧
          Spec.post { bid := "12345", vcd := "VCD123" }
                    { success := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def ComputeSuccessContract : Contract Input Mid where
  pre  := fun i => i.bid ≠ "" ∧ i.vcd ≠ ""
  post := fun i m => m.success = (i.bid ≠ "" ∧ i.vcd ≠ "") ∧
                     (m.message = "VCD submission failed" ↔ i.bid = "" ∨ i.vcd = "")

def HandleResultContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.success = true ↔ m.success) ∧
                     (o.success = false → o.message = m.message)

theorem po1 : Contract.Compatible ComputeSuccessContract HandleResultContract := by
  discharge_po1 [ComputeSuccessContract, HandleResultContract, Spec]

theorem po2 : Contract.Refines (ComputeSuccessContract.seq HandleResultContract) Spec := by
  discharge_po2 [ComputeSuccessContract, HandleResultContract, Spec]

-- L2 ComputeSuccessContract (success=True)

def ComputeSuccessContractImpl (x : Input) : Mid :=
  { success := x.bid ≠ "" ∧ x.vcd ≠ "",
    message := if x.bid = "" ∨ x.vcd = "" then "VCD submission failed" else "" }

theorem ComputeSuccessContractImpl_ok : ComputeSuccessContract.Satisfies ComputeSuccessContractImpl := by
  discharge_po3 [ComputeSuccessContract, ComputeSuccessContractImpl]

-- L2 HandleResultContract (success=True)

def HandleResultContractImpl (x : Mid) : Output :=
  { success := decide (x.success),
    message := if x.success then "" else x.message }

theorem HandleResultContractImpl_ok : HandleResultContract.Satisfies HandleResultContractImpl := by
  discharge_po3 [HandleResultContract, HandleResultContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (HandleResultContractImpl ∘ ComputeSuccessContractImpl) :=
  Contract.system_sound po1 po2 ComputeSuccessContractImpl_ok HandleResultContractImpl_ok
