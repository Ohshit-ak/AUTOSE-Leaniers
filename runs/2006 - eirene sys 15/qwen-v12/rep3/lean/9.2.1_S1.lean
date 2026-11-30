import ContractForge
open ContractForge

-- 9.2.1/S1: Within each GSM-R network, each Train Number shall be unique for the period of the journey.
-- compiles: True · rejects_bad_example: None · checked: True

structure TrainNumber where
  value : String
  deriving DecidableEq, Repr

structure Journey where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

structure Input where
  journey : Journey
  deriving DecidableEq, Repr

structure Output where
  journey : Journey
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.journey.trainNumbers.Nodup

example : Spec.pre { journey := { trainNumbers := [{ value := "TN1" }, { value := "TN2" }] } } ∧
          Spec.post { journey := { trainNumbers := [{ value := "TN1" }, { value := "TN2" }] } }
                    { journey := { trainNumbers := [{ value := "TN1" }, { value := "TN2" }] } } := by
  unfold Spec; decide
