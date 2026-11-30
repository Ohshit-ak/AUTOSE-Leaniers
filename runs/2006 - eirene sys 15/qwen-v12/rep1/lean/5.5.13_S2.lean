import ContractForge
open ContractForge

-- 5.5.13/S2: It shall be possible to store a priority in association with a stored number.
-- compiles: False · rejects_bad_example: None · checked: False

structure Priority where
  value : Nat
  deriving DecidableEq, Repr

structure Number where
  value : Nat
  priority : Option Priority
  deriving DecidableEq, Repr

structure Input where
  numbers : List Number
  deriving DecidableEq, Repr

structure Output where
  numbers : List Number
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.Nodup
  post := fun i o => o.numbers = i.numbers ∧
                     ∀ n ∈ o.numbers, n.priority = i.n.priority

example : Spec.pre { numbers := [{ value := 1, priority := some { value := 2 } },
                                  { value := 3, priority := none }] } ∧
          Spec.post { numbers := [{ value := 1, priority := some { value := 2 } },
                                  { value := 3, priority := none }] }
                    { numbers := [{ value := 1, priority := some { value := 2 } },
                                  { value := 3, priority := none }] } := by
  unfold Spec; decide
