import ContractForge
open ContractForge

-- 5.2.3.26: 5.2.3.26 It shall be possible for the driver to register and deregister a train number in the following ways: 1) enter train number; (M) 2) initiate automated request (applicable only for leading driver). (O)

-- L0 spec

structure TrainNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

structure Output where
  trainNumbers : List TrainNumber
  action      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumbers.Nodup
  post := fun i o => (o.action = "registered" ↔
    ∃ tn ∈ i.trainNumbers, o.trainNumbers.contains tn) ∧
    (o.action = "deregistered" ↔
    o.trainNumbers.length = i.trainNumbers.length - 1 ∧
    ∀ tn ∈ i.trainNumbers, o.trainNumbers.contains tn → o.trainNumbers.count tn = i.trainNumbers.count tn - 1)

example : Spec.pre { trainNumbers := [{ number := "12345" }, { number := "67890" }] } ∧ Spec.post { trainNumbers := [{ number := "12345" }, { number := "67890" }] } { trainNumbers := [{ number := "12345" }, { number := "67890" }], action := "registered" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  action : String
  tn     : TrainNumber
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

def RegisterTrainContract : Contract Input Mid where
  pre  := fun i => i.trainNumbers.Nodup
  post := fun i m => (m.action = "registered" ∧ ∃ tn ∈ i.trainNumbers, m.tn = tn) ∧ m.trainNumbers = i.trainNumbers

def DeregisterTrainContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => m.action = "deregistered" ∧
    o.trainNumbers.length = m.trainNumbers.length - 1 ∧
    ∀ tn ∈ m.trainNumbers, o.trainNumbers.contains tn → o.trainNumbers.count tn = m.trainNumbers.count tn - 1



theorem po1 : Contract.Compatible RegisterTrainContract DeregisterTrainContract := by
  discharge_po1 [RegisterTrainContract, DeregisterTrainContract, Spec]

theorem po2 : Contract.Refines (RegisterTrainContract.seq DeregisterTrainContract) Spec := by
  discharge_po2 [RegisterTrainContract, DeregisterTrainContract, Spec]

-- L2 RegisterTrainContract (success=False)

def RegisterTrainContractImpl (x : Input) : Mid :=
  { action := "registered",
    tn := x.trainNumbers[0],
    trainNumbers := x.trainNumbers }

-- L2 DeregisterTrainContract (success=False)

def DeregisterTrainContractImpl (x : Mid) : Output :=
  { trainNumbers := x.trainNumbers.filter (fun tn => ¬ x.trainNumbers.count tn = x.trainNumbers.count tn - 1),
    action := x.action }
