import ContractForge
open ContractForge

-- 4.9.10.5: The driver shall be able to use the Reversing function without needing to re-confirm the train data.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainData : String
  deriving DecidableEq, Repr

structure Output where
  reversed : String
  trainData : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainData ≠ ""
  post := fun i o => o.reversed = String.ofList (i.trainData.toList.reverse) ∧
                     o.trainData = i.trainData

example : Spec.pre { trainData := "12345" } ∧
          Spec.post { trainData := "12345" }
                    { reversed := "54321", trainData := "12345" } := by
  unfold Spec; decide
