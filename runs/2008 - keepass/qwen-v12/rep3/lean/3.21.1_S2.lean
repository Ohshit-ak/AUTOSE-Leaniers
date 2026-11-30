import ContractForge
open ContractForge

-- 3.21.1/S2: They can be added to user's database by using TAN wizard and can contain all letters and numbers.
-- compiles: False · rejects_bad_example: None · checked: False

structure TAN where
  value : String
  deriving DecidableEq, Repr

structure Input where
  database : List TAN
  value    : String
  deriving DecidableEq, Repr

structure Output where
  database : List TAN
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.value.toList.all (·.isDigit ∨ ·.isAlpha) = true
  post := fun i o => o.database = i.database ++ [{ value := i.value }]

example : Spec.pre { database := [], value := "Abc123" } ∧
          Spec.post { database := [], value := "Abc123" }
                    { database := [{ value := "Abc123" }] } := by
  unfold Spec; decide
