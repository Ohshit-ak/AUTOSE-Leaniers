import ContractForge
open ContractForge

-- 7.2.3.4: 7.2.3.4 When switched off, the radio shall retain any settings and numbers which are stored at the time the radio is switched off. (M) Select language
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  settings : String
  numbers  : List Nat
  switchedOff : Bool
  deriving DecidableEq, Repr

structure Output where
  settings : String
  numbers  : List Nat
  switchedOff : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.switchedOff
  post := fun i o => (o.settings = i.settings ∧ o.numbers = i.numbers ∧ o.switchedOff = i.switchedOff) ∧
                     (o.switchedOff = true → o.settings = i.settings ∧ o.numbers = i.numbers)

example : Spec.pre { settings := "English", numbers := [123, 456], switchedOff := true } ∧
          Spec.post { settings := "English", numbers := [123, 456], switchedOff := true }
                    { settings := "English", numbers := [123, 456], switchedOff := true } := by
  unfold Spec; decide
