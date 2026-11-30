import ContractForge
open ContractForge

-- 11.2.1.2: 11.2.1.2 The primary usage of functional addressing will be for controllers to establish communications with train drivers by making use of the train number. The train number will vary between journeys although EIRENE equipment in the cab is unlikely to change. (I)

-- L0 spec

structure TrainNumber where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  trainNumber : TrainNumber
  cabEquipment : Nat
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber.value ≠ 0
  post := fun i o => (o.success = true ↔
    i.trainNumber.value = i.cabEquipment) ∧
    (o.success = false → o.message = "Train number does not match cab equipment")

example : Spec.pre { trainNumber := { value := 123 }, cabEquipment := 123 } ∧
          Spec.post { trainNumber := { value := 123 }, cabEquipment := 123 }
                    { success := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def ComputeSuccessContract : Contract Input Mid where
  pre  := fun i => i.trainNumber.value ≠ 0
  post := fun i m => m.success = (i.trainNumber.value = i.cabEquipment) ∧
                     (m.success = false → m.message = "Train number does not match cab equipment")

def GenerateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.success = m.success ∧
                     (o.success = false → o.message = m.message)

theorem po1 : Contract.Compatible ComputeSuccessContract GenerateOutputContract := by
  discharge_po1 [ComputeSuccessContract, GenerateOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeSuccessContract.seq GenerateOutputContract) Spec := by
  discharge_po2 [ComputeSuccessContract, GenerateOutputContract, Spec]

-- L2 ComputeSuccessContract (success=True)

def ComputeSuccessContractImpl (x : Input) : Mid :=
  { success := x.trainNumber.value = x.cabEquipment,
    message := if x.trainNumber.value = x.cabEquipment then "" else "Train number does not match cab equipment" }

theorem ComputeSuccessContractImpl_ok : ComputeSuccessContract.Satisfies ComputeSuccessContractImpl := by
  discharge_po3 [ComputeSuccessContract, ComputeSuccessContractImpl]

-- L2 GenerateOutputContract (success=True)

def GenerateOutputContractImpl (x : Mid) : Output :=
  { success := x.success,
    message := if x.success then "" else x.message }

theorem GenerateOutputContractImpl_ok : GenerateOutputContract.Satisfies GenerateOutputContractImpl := by
  discharge_po3 [GenerateOutputContract, GenerateOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (GenerateOutputContractImpl ∘ ComputeSuccessContractImpl) :=
  Contract.system_sound po1 po2 ComputeSuccessContractImpl_ok GenerateOutputContractImpl_ok
