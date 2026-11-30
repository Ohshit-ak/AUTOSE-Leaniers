import ContractForge
open ContractForge

-- 4.7.1.1: The ETCS trainborne equipment shall transmit its own train identification to the RBC.
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainIdentification where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  trainId : Nat
  deriving DecidableEq, Repr

structure Output where
  transmittedId : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.transmittedId = i.trainId

example : Spec.pre { trainId := 12345 } ∧
          Spec.post { trainId := 12345 }
                    { transmittedId := 12345 } := by
  unfold Spec; decide
