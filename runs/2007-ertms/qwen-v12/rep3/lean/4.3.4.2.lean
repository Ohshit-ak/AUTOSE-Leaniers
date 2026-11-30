import ContractForge
open ContractForge

-- 4.3.4.2: On lines fitted with RBC, the ETCS trainborne equipment shall be able to transmit the location of the entire train to the RBC.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainLocation : Nat
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.transmitted = true ↔ i.trainLocation ≤ 1000

example : Spec.pre { trainLocation := 500 } ∧
          Spec.post { trainLocation := 500 }
                    { transmitted := true } := by
  unfold Spec; decide
