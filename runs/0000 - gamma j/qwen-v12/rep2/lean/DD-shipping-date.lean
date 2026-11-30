import ContractForge
open ContractForge

-- DD-shipping-date: Date when the specified order is shipped; format MM/DD/YYYY
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (1 ≤ i.raw.length ∧ i.raw.length ≤ 10 ∧
     i.raw.toList.all (·.isDigit) = true ∧
     i.raw.toList.splitOn '/' = some [m, d, y] ∧
     1 ≤ m ∧ m ≤ 12 ∧
     1 ≤ d ∧ d ≤ 31 ∧
     1900 ≤ y ∧ y ≤ 2100)

example : Spec.pre { raw := "01/01/2020" } ∧
          Spec.post { raw := "01/01/2020" }
                    { valid := true } := by
  unfold Spec; decide
