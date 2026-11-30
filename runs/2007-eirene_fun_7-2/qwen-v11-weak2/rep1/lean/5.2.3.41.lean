import ContractForge
open ContractForge

-- 5.2.3.41: 5.2.3.41 It should be possible for the driver to store and overwrite numbers and their details in the Cab radio. (O) Invoke supplementary services
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  number  : Nat
  detail  : String
  existing : Option Nat
  deriving DecidableEq, Repr

structure Output where
  number  : Nat
  detail  : String
  existing : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.existing = some (i.number - 1) ∨ i.existing = none
  post := fun i o => (o.number = i.number ∧ o.detail = i.detail ∧ o.existing = i.existing) ∨
                      (o.number = i.existing.getD (i.number - 1) ∧ o.detail = "" ∧ o.existing = some (i.number - 1))

example : Spec.pre { number := 5, detail := "Radio service", existing := some 4 } ∧
          Spec.post { number := 5, detail := "Radio service", existing := some 4 }
                     { number := 5, detail := "Radio service", existing := some 4 } := by
  unfold Spec; decide
