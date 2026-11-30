import ContractForge
open ContractForge

-- 4.9.10.5: The driver shall be able to use the Reversing function without needing to re-confirm the train data.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainData : String
  reversing : Bool
  deriving DecidableEq, Repr

structure Output where
  trainData : String
  reversing : Bool
  success   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reversing = true
  post := fun i o => o.success = true ∧
                     o.trainData = i.trainData ∧
                     o.reversing = i.reversing

example : Spec.pre { trainData := "123456", reversing := true } ∧
          Spec.post { trainData := "123456", reversing := true }
                    { success := true, trainData := "123456", reversing := true } := by
  unfold Spec; decide
