import ContractForge
open ContractForge

-- 4.7.1.1: The ETCS trainborne equipment shall transmit its own train identification to the RBC.
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainIdentification where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  trainId : TrainIdentification
  deriving DecidableEq, Repr

structure Output where
  transmitted : TrainIdentification
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.transmitted = i.trainId

example : Spec.pre { trainId := { id := 1234 } } ∧
          Spec.post { trainId := { id := 1234 } } { transmitted := { id := 1234 } } := by
  unfold Spec; decide
