import ContractForge
open ContractForge

-- 3./S2: In this module you will see that every capture of data will be validated and checked on saving into the database.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ ""
  post := fun i o => (o.valid = true ↔
    i.data.length ≤ 100 ∧
    i.data.toList.all Char.isAlphanum = true)

example : Spec.pre { data := "exampleData" } ∧
          Spec.post { data := "exampleData" }
                    { valid := true } := by
  unfold Spec; decide
