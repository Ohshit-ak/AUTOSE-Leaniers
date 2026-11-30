import ContractForge
open ContractForge

-- 5.2.3.31: 5.2.3.31 The driver of the previously registered train shall be informed (by audible and visual indications) that his train number has been overridden by another driver. (M)

-- L0 spec

structure Train where
  trainNumber : Nat
  driver      : String
  deriving DecidableEq, Repr

structure Input where
  previousTrain : Option Train
  newTrain      : Train
  deriving DecidableEq, Repr

structure Output where
  previousTrain : Option Train
  newTrain      : Train
  driverNotified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.previousTrain.isSome
  post := fun i o => o.previousTrain = i.previousTrain ∧
                     o.newTrain = i.newTrain ∧
                     (o.driverNotified = true ↔
                      i.previousTrain.getD { trainNumber := 0, driver := "" } ≠
                      { trainNumber := i.newTrain.trainNumber, driver := o.newTrain.driver })

example : Spec.pre { previousTrain := some { trainNumber := 1, driver := "Alice" },
                     newTrain := { trainNumber := 2, driver := "Bob" } } ∧
          Spec.post { previousTrain := some { trainNumber := 1, driver := "Alice" },
                      newTrain := { trainNumber := 2, driver := "Bob" } }
                    { previousTrain := some { trainNumber := 1, driver := "Alice" },
                      newTrain := { trainNumber := 2, driver := "Bob" },
                      driverNotified := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  driverNotified : Bool
  previousTrain : Option Train
  newTrain : Train
  deriving DecidableEq, Repr

def ComputeDriverNotifiedContract : Contract Input Mid where
  pre  := fun i => i.previousTrain.isSome
  post := fun i m => (m.driverNotified = 
                     (i.previousTrain.getD { trainNumber := 0, driver := "" } ≠ 
                      { trainNumber := i.newTrain.trainNumber, driver := i.newTrain.driver })) ∧ m.previousTrain = i.previousTrain ∧ m.newTrain = i.newTrain

def NotifyDriverContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.previousTrain = m.previousTrain ∧
                     o.newTrain = m.newTrain ∧
                     (o.driverNotified = true ↔ m.driverNotified)

theorem po1 : Contract.Compatible ComputeDriverNotifiedContract NotifyDriverContract := by
  discharge_po1 [ComputeDriverNotifiedContract, NotifyDriverContract, Spec]

theorem po2 : Contract.Refines (ComputeDriverNotifiedContract.seq NotifyDriverContract) Spec := by
  discharge_po2 [ComputeDriverNotifiedContract, NotifyDriverContract, Spec]

-- L2 ComputeDriverNotifiedContract (success=True)

def ComputeDriverNotifiedContractImpl (x : Input) : Mid :=
  { driverNotified := x.previousTrain.getD { trainNumber := 0, driver := "" } ≠ 
                      { trainNumber := x.newTrain.trainNumber, driver := x.newTrain.driver },
    previousTrain := x.previousTrain,
    newTrain := x.newTrain }

theorem ComputeDriverNotifiedContractImpl_ok : ComputeDriverNotifiedContract.Satisfies ComputeDriverNotifiedContractImpl := by
  discharge_po3 [ComputeDriverNotifiedContract, ComputeDriverNotifiedContractImpl]

-- L2 NotifyDriverContract (success=True)

def NotifyDriverContractImpl (x : Mid) : Output :=
  { previousTrain := x.previousTrain,
    newTrain := x.newTrain,
    driverNotified := decide (x.driverNotified) }

theorem NotifyDriverContractImpl_ok : NotifyDriverContract.Satisfies NotifyDriverContractImpl := by
  discharge_po3 [NotifyDriverContract, NotifyDriverContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (NotifyDriverContractImpl ∘ ComputeDriverNotifiedContractImpl) :=
  Contract.system_sound po1 po2 ComputeDriverNotifiedContractImpl_ok NotifyDriverContractImpl_ok
