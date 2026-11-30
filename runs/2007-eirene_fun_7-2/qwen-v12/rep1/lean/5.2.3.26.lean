import ContractForge
open ContractForge

-- 5.2.3.26: 5.2.3.26 It shall be possible for the driver to register and deregister a train number in the following ways: 1) enter train number; (M) 2) initiate automated request (applicable only for leading driver). (O)
-- compiles: False · rejects_bad_example: None · checked: False

structure TrainNumber where
  number : String
  deriving DecidableEq, Repr

structure Driver where
  isLeading : Bool
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

structure Input where
  isLeading : Bool
  trainNumber : Option TrainNumber
  deriving DecidableEq, Repr

structure Output where
  isLeading : Bool
  trainNumbers : List TrainNumber
  action : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber = some _ ∨ i.isLeading
  post := fun i o => o.isLeading = i.isLeading ∧
                     (o.action = "registered" ↔ o.trainNumbers.contains i.trainNumber.getD none) ∧
                     (o.action = "deregistered" ↔ o.trainNumbers.count (fun t => t.number = i.trainNumber.getD none) = 0)

example : Spec.pre { isLeading := true, trainNumber := none } ∧
          Spec.post { isLeading := true, trainNumber := none }
                    { isLeading := true, trainNumbers := [], action := "deregistered" } := by
  unfold Spec; decide

example : Spec.pre { isLeading := false, trainNumber := some { number := "12345" } } ∧
          Spec.post { isLeading := false, trainNumber := some { number := "12345" } }
                    { isLeading := false, trainNumbers := [{ number := "12345" }], action := "registered" } := by
  unfold Spec; decide
