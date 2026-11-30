import ContractForge
open ContractForge

-- 4.3.4.2: On lines fitted with RBC, the ETCS trainborne equipment shall be able to transmit the location of the entire train to the RBC.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainLocation : Nat -- location in meters
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  trainLocationTransmitted : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true -- no assumptions about the input
  post := fun i o => o.transmitted = true ∧
                     o.trainLocationTransmitted = i.trainLocation

example : Spec.pre { trainLocation := 12345 } ∧
          Spec.post { trainLocation := 12345 } { transmitted := true, trainLocationTransmitted := 12345 } := by
  unfold Spec; decide
