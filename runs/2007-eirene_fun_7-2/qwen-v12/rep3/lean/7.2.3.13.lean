import ContractForge
open ContractForge

-- 7.2.3.13: 7.2.3.13 It shall be possible for the user to store and/or overwrite numbers and their details in the radio. (M) Computer interface
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  number  : Nat
  details : String
  deriving DecidableEq, Repr

structure Output where
  stored  : Bool
  number  : Nat
  details : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.stored = true ∧
                     (o.number = i.number ∨ (o.number ≠ i.number ∧ o.number = i.number)) ∧
                     o.details = i.details

example : Spec.pre { number := 5, details := "details" } ∧
          Spec.post { number := 5, details := "details" }
                    { stored := true, number := 5, details := "details" } := by
  unfold Spec; decide
