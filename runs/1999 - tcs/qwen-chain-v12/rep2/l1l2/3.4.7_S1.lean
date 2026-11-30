import ContractForge
open ContractForge

-- 3.4.7/S1: The TCS shall be able to access data storage devices. [SSS339] The TCS shall have the functionality to transfer digital data as well as digital imagery to and from data storage devices. [SSS340]

-- L0 spec

structure Input where
  dataStorageDevice : String
  data              : List String
  imagery           : List String
  deriving DecidableEq, Repr

structure Output where
  transferredData  : List String
  transferredImagery : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ [] ∨ i.imagery ≠ []
  post := fun i o => (o.transferredData = i.data ∧ o.transferredImagery = i.imagery) ∨
                     (o.transferredData = [] ∧ o.transferredImagery = []) ∧
                     (o.transferredData.length + o.transferredImagery.length = i.data.length + i.imagery.length)

example : Spec.pre { dataStorageDevice := "device1", data := ["data1", "data2"], imagery := ["img1"] } ∧
          Spec.post { dataStorageDevice := "device1", data := ["data1", "data2"], imagery := ["img1"] }
                    { transferredData := ["data1", "data2"], transferredImagery := ["img1"] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  transferredData  : List String
  transferredImagery : List String
  totalLength      : Nat
  deriving DecidableEq, Repr

def TransferDataContract : Contract Input Mid where
  pre  := fun i => i.data ≠ [] ∨ i.imagery ≠ []
  post := fun i m => m.transferredData = i.data ∧ m.transferredImagery = i.imagery ∧
                     m.totalLength = i.data.length + i.imagery.length

def FinalizeTransferContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.transferredData = [] ∧ m.transferredImagery = []) ∨
                     (o.transferredData = m.transferredData ∧ o.transferredImagery = m.transferredImagery) ∧
                     (o.transferredData.length + o.transferredImagery.length = m.totalLength)

theorem po1 : Contract.Compatible TransferDataContract FinalizeTransferContract := by
  discharge_po1 [TransferDataContract, FinalizeTransferContract, Spec]

theorem po2 : Contract.Refines (TransferDataContract.seq FinalizeTransferContract) Spec := by
  discharge_po2 [TransferDataContract, FinalizeTransferContract, Spec]

-- L2 TransferDataContract (success=True)

def TransferDataContractImpl (x : Input) : Mid :=
  { transferredData := x.data,
    transferredImagery := x.imagery,
    totalLength := x.data.length + x.imagery.length }

theorem TransferDataContractImpl_ok : TransferDataContract.Satisfies TransferDataContractImpl := by
  discharge_po3 [TransferDataContract, TransferDataContractImpl]

-- L2 FinalizeTransferContract (success=False)

def FinalizeTransferContractImpl (x : Mid) : Output :=
  { transferredData := x.transferredData, transferredImagery := x.transferredImagery }
