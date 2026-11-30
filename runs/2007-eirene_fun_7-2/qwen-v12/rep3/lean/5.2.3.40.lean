import ContractForge
open ContractForge

-- 5.2.3.40: 5.2.3.40 It shall be possible for the driver to find and display stored numbers and their information. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure StoredNumber where
  number : Nat
  info   : String
  deriving DecidableEq, Repr

structure Input where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

structure Output where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.Nodup ∧ i.numbers.all (fun n => n.info ≠ "")
  post := fun i o => o.numbers = i.numbers

example : Spec.pre { numbers := [{ number := 1, info := "Home" },
                                  { number := 2, info := "Work" }] } ∧
          Spec.post { numbers := [{ number := 1, info := "Home" },
                                  { number := 2, info := "Work" }] }
                    { numbers := [{ number := 1, info := "Home" },
                                  { number := 2, info := "Work" }] } := by
  unfold Spec; decide
