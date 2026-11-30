import ContractForge
open ContractForge

-- 7.2.3.13: 7.2.3.13 It shall be possible for the user to store and/or overwrite numbers and their details in the radio. (M) Computer interface
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  number   : Nat
  details  : String
  radio    : String
  deriving DecidableEq, Repr

structure Output where
  radio    : String
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radio ≠ ""
  post := fun i o => (o.accepted = true ↔ i.radio ≠ "" ∧
                      (i.number = 0 → o.radio = i.radio) ∧
                      (i.number ≠ 0 → o.radio = i.radio))

example : Spec.pre { number := 5, details := "details", radio := "radio123" } ∧
          Spec.post { number := 5, details := "details", radio := "radio123" }
                    { accepted := true, radio := "radio123" } := by
  unfold Spec; decide
