import ContractForge
open ContractForge

-- 5.2.3.40: 5.2.3.40 It shall be possible for the driver to find and display stored numbers and their information. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure StoredNumber where
  number : Nat
  information : String
  deriving DecidableEq, Repr

structure Input where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

structure Output where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.Nodup
  post := fun i o => List.Perm i.numbers o.numbers ∧
                     (o.numbers.length ≤ i.numbers.length)

example : Spec.pre { numbers := [{ number := 5, information := "Test info" }] } ∧
          Spec.post { numbers := [{ number := 5, information := "Test info" }] }
                    { numbers := [{ number := 5, information := "Test info" }] } := by
  unfold Spec; decide
