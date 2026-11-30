import ContractForge
open ContractForge

-- 5.5.13/S2: It shall be possible to store a priority in association with a stored number.
-- compiles: True · rejects_bad_example: True · checked: True

structure Priority where
  value : Nat
  deriving DecidableEq, Repr

structure Number where
  value : String
  priority : Option Priority
  deriving DecidableEq, Repr

structure Input where
  numbers : List Number
  deriving DecidableEq, Repr

structure Output where
  numbers : List Number
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.numbers = i.numbers

example : Spec.pre { numbers := [{ value := "123456", priority := some { value := 1 } },
                                  { value := "789012", priority := none }] } ∧
          Spec.post { numbers := [{ value := "123456", priority := some { value := 1 } },
                                  { value := "789012", priority := none }] }
                    { numbers := [{ value := "123456", priority := some { value := 1 } },
                                  { value := "789012", priority := none }] } := by
  unfold Spec; decide
