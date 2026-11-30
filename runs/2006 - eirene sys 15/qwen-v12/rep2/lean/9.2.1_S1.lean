import ContractForge
open ContractForge

-- 9.2.1/S1: Within each GSM-R network, each Train Number shall be unique for the period of the journey.
-- compiles: True · rejects_bad_example: None · checked: False

structure TrainNumber where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

structure Output where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.trainNumbers.Nodup

example : Spec.pre { trainNumbers := [] } ∧
          Spec.post { trainNumbers := [] } { trainNumbers := [] } := by
  unfold Spec; decide
