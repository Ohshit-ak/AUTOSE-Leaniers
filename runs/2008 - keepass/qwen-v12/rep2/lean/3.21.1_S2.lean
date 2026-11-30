import ContractForge
open ContractForge

-- 3.21.1/S2: They can be added to user's database by using TAN wizard and can contain all letters and numbers.
-- compiles: True · rejects_bad_example: True · checked: True

structure TAN where
  value : String
  deriving DecidableEq, Repr

structure Input where
  value : String
  deriving DecidableEq, Repr

structure Output where
  added : Bool
  value : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.value ≠ "" ∧ i.value.toList.all Char.isAlphanum = true
  post := fun i o => o.added = true ∧
                     (o.value = i.value ∧ i.value ≠ "" ↔
                      o.added = true) ∧
                     (o.value = "" ↔ o.added = false)

example : Spec.pre { value := "A1B2C3" } ∧
          Spec.post { value := "A1B2C3" }
                    { added := true, value := "A1B2C3" } := by
  unfold Spec; decide
