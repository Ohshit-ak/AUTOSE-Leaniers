import ContractForge
open ContractForge

-- DD-location: Place where the item is kept in the warehouse in the form of (aisle, column, shelf)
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
    (i.raw.length = 3 ∧
     i.raw.toList.drop 0.2 = ["aisle", "column", "shelf"] ∧
     i.raw.toList.map String.toInt.all (·.isDigit) = true)

example : Spec.pre { raw := "aisle123,column456,shelf789" } ∧
          Spec.post { raw := "aisle123,column456,shelf789" }
                    { valid := true } := by
  unfold Spec; decide
