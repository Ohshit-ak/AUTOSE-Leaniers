import ContractForge
open ContractForge

-- 7.2.3.13: 7.2.3.13 It shall be possible for the user to store and/or overwrite numbers and their details in the radio. (M) Computer interface
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  number   : Nat
  detail   : String
  radio    : String
  deriving DecidableEq, Repr

structure Output where
  stored   : Bool
  radio    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.number ≠ 0 ∧ i.detail ≠ "" ∧ i.radio.length ≤ 100
  post := fun i o =>
    o.stored = true ∧
    o.radio = i.radio ∧
    (i.number ≤ 9999 → o.radio.length ≤ 100)

example : Spec.pre { number := 1234, detail := "test", radio := "radio123" } ∧
          Spec.post { number := 1234, detail := "test", radio := "radio123" }
                     { stored := true, radio := "radio123" } := by
  unfold Spec; decide
