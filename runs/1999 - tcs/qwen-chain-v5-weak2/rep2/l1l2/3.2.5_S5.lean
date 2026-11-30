import ContractForge
open ContractForge

-- 3.2.5/S5: The TCS shall have the capability to interoperate with a data server to receive, extract, and push intelligence data. [SSS212] The TCS shall have the capability to use cable to deliver live video imagery in multiple locations. [SSS213] The TCS shall have the ability to interface with Service specific ground and airborne Ultra High Frequency (UHF), Very High Frequency (VHF), UHF/VHF, and High Frequency (HF) radios for digital message transmission while using the same radios for record traffic. [SSS214] Record traffic is defined as operational/voice communications.

-- L0 spec

structure Input where
  dataServer : String
  videoCables : List String
  radios : List String
  liveVideo : Bool
  interfacedRadios : Bool
  deriving DecidableEq, Repr

structure Output where
  receivedData : Bool
  liveVideo : Bool
  interfacedRadios : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dataServer ≠ "" ∧ i.videoCables.Nodup ∧ i.radios.Nodup
  post := fun i o => (o.receivedData = true ↔
    i.dataServer ≠ "" ∧
    (∃ v ∈ i.videoCables, o.liveVideo = true) ∧
    (∃ r ∈ i.radios, o.interfacedRadios = true)) ∧
    (o.liveVideo = true ↔
    ∃ v ∈ i.videoCables, i.videoCables.count v = 1) ∧
    (o.interfacedRadios = true ↔
    ∃ r ∈ i.radios, r = "UHF" ∨ r = "VHF" ∨ r = "UHF/VHF" ∨ r = "HF")

example : Spec.pre { dataServer := "server1", videoCables := ["cable1", "cable2"], radios := ["UHF", "VHF", "UHF/VHF", "HF"], liveVideo := true, interfacedRadios := true } ∧
          Spec.post { dataServer := "server1", videoCables := ["cable1", "cable2"], radios := ["UHF", "VHF", "UHF/VHF", "HF"], liveVideo := true, interfacedRadios := true }
                    { receivedData := true, liveVideo := true, interfacedRadios := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  liveVideo : Bool
  interfacedRadios : Bool
  deriving DecidableEq, Repr

def ComputeIntermediateContract : Contract Input Mid where
  pre  := fun i => i.dataServer ≠ "" ∧ i.videoCables.Nodup ∧ i.radios.Nodup
  post := fun i m => (m.liveVideo = true ↔
    ∃ v ∈ i.videoCables, i.videoCables.count v = 1) ∧
    (m.interfacedRadios = true ↔
    ∃ r ∈ i.radios, r = "UHF" ∨ r = "VHF" ∨ r = "UHF/VHF" ∨ r = "HF")

def ProduceOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.receivedData = true ↔
    m.liveVideo = true ∧
    m.interfacedRadios = true) ∧
    (o.liveVideo = true ↔
    m.liveVideo = true) ∧
    (o.interfacedRadios = true ↔
    m.interfacedRadios = true)

theorem po1 : Contract.Compatible ComputeIntermediateContract ProduceOutputContract := by
  discharge_po1 [ComputeIntermediateContract, ProduceOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeIntermediateContract.seq ProduceOutputContract) Spec := by
  discharge_po2 [ComputeIntermediateContract, ProduceOutputContract, Spec]

-- L2 ComputeIntermediateContract (success=True)

def ComputeIntermediateContractImpl (x : Input) : Mid :=
  { liveVideo := decide (∃ v ∈ x.videoCables, x.videoCables.count v = 1),
    interfacedRadios := decide (∃ r ∈ x.radios, r = "UHF" ∨ r = "VHF" ∨ r = "UHF/VHF" ∨ r = "HF") }

theorem ComputeIntermediateContractImpl_ok : ComputeIntermediateContract.Satisfies ComputeIntermediateContractImpl := by
  discharge_po3 [ComputeIntermediateContract, ComputeIntermediateContractImpl]

-- L2 ProduceOutputContract (success=True)

def ProduceOutputContractImpl (x : Mid) : Output :=
  { receivedData := decide (x.liveVideo = true ∧
    x.interfacedRadios = true),
    liveVideo := decide (x.liveVideo = true),
    interfacedRadios := decide (x.interfacedRadios = true) }

theorem ProduceOutputContractImpl_ok : ProduceOutputContract.Satisfies ProduceOutputContractImpl := by
  discharge_po3 [ProduceOutputContract, ProduceOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ProduceOutputContractImpl ∘ ComputeIntermediateContractImpl) :=
  Contract.system_sound po1 po2 ComputeIntermediateContractImpl_ok ProduceOutputContractImpl_ok
