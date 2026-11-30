import ContractForge
open ContractForge

-- 3./S2: In this module you will see that every capture of data will be validated and checked on saving into the database.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.data.isEmpty → o.message = "Data cannot be empty.") ∧
    (i.data.length ≤ 100 → o.message = "Data is valid.") ∧
    (i.data.length > 100 → o.message = "Data exceeds maximum length of 100 characters.") ∧
    (o.valid = false ↔ i.data.isEmpty) ∧
    (o.valid = true ↔ i.data.length ≤ 100) ∧
    (o.message = i.data ∧ o.valid = false) ∧
    (o.message = "Data cannot be empty." ∧ o.valid = false ∧ i.data.isEmpty) ∧
    (o.message = "Data is valid." ∧ o.valid = true ∧ i.data.length ≤ 100) ∧
    (o.message = "Data exceeds maximum length of 100 characters." ∧ o.valid = false ∧ i.data.length > 100)

example : Spec.pre { data := "test" } ∧ Spec.post { data := "test" } { valid := false, message := "Data is valid." } := by
  unfold Spec; decide
