import ContractForge
open ContractForge

-- 5.2.3.41: 5.2.3.41 It should be possible for the driver to store and overwrite numbers and their details in the Cab radio. (O) Invoke supplementary services
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  number   : Nat
  details  : String
  existing : Option Nat
  deriving DecidableEq, Repr

structure Output where
  number   : Nat
  details  : String
  existing : Option Nat
  success  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.existing = some 0 ∨ i.existing = some 1
  post := fun i o => o.success ↔
    (i.existing = some 0 → o.number = i.number ∧ o.details = i.details) ∧
    (i.existing = some 1 → o.number = i.number ∧ o.details = i.details) ∧
    (i.existing = none → o.number = i.number ∧ o.details = i.details)

example : Spec.pre { number := 123, details := "Test details", existing := some 0 } ∧
          Spec.post { number := 123, details := "Test details", existing := some 0 }
                    { number := 123, details := "Test details", existing := some 0, success := true } := by
  unfold Spec; decide
