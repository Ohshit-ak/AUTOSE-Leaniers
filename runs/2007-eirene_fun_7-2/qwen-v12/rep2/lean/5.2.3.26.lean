import ContractForge
open ContractForge

-- 5.2.3.26: 5.2.3.26 It shall be possible for the driver to register and deregister a train number in the following ways: 1) enter train number; (M) 2) initiate automated request (applicable only for leading driver). (O)
-- compiles: False · rejects_bad_example: None · checked: False

structure TrainNumber where
  number : String
  deriving DecidableEq, Repr

structure Driver where
  registeredTrainNumbers : List TrainNumber
  initiating : Bool
  deriving DecidableEq, Repr

structure Input where
  trainNumber : String
  initiating  : Bool
  deriving DecidableEq, Repr

structure Output where
  registeredTrainNumbers : List TrainNumber
  initiating             : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ ""
  post := fun i o => (o.initiating = i.initiating →
    (o.registeredTrainNumbers = i.registeredTrainNumbers ∧
     (i.initiating →
       ∃ tn ∈ i.registeredTrainNumbers, tn.number = i.trainNumber) ∧
     (¬i.initiating →
       o.registeredTrainNumbers = i.registeredTrainNumbers.filter (fun tn => tn.number ≠ i.trainNumber)))) ∧
    (o.initiating = true →
     o.registeredTrainNumbers = i.registeredTrainNumbers.filter (fun tn => tn.number ≠ i.trainNumber))

example : Spec.pre { trainNumber := "12345", initiating := false } ∧
          Spec.post { trainNumber := "12345", initiating := false }
                    { registeredTrainNumbers := [], initiating := false } := by
  unfold Spec; decide
