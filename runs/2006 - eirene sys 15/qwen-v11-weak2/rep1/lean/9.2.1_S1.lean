import ContractForge
open ContractForge

-- 9.2.1/S1: Within each GSM-R network, each Train Number shall be unique for the period of the journey.
-- compiles: True · rejects_bad_example: None · checked: True

structure TrainNumber where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  journey : Nat
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

structure Output where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.trainNumbers.Nodup ∧
                     (∀ tn ∈ o.trainNumbers, tn.value < i.journey) ∧
                     (o.trainNumbers.length = i.trainNumbers.length)

example : Spec.pre { journey := 100, trainNumbers := [{ value := 1 }, { value := 2 }] } ∧
          Spec.post { journey := 100, trainNumbers := [{ value := 1 }, { value := 2 }] }
                    { trainNumbers := [{ value := 1 }, { value := 2 }] } := by
  unfold Spec; decide
