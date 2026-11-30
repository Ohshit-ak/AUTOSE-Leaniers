import ContractForge
open ContractForge

-- 5.2.3.4: 5.2.3.4 When switched off, the radio shall retain any numbers which are stored at the time the radio is switched off. (M) Switch radio MMI on/off
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  storedNumbers : List Nat
  deriving DecidableEq, Repr

structure Output where
  storedNumbers : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.storedNumbers.Nodup
  post := fun i o => i.storedNumbers = o.storedNumbers

example : Spec.pre { storedNumbers := [5, 10, 15] } ∧
          Spec.post { storedNumbers := [5, 10, 15] } { storedNumbers := [5, 10, 15] } := by
  unfold Spec; decide
