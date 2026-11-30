import ContractForge
open ContractForge

-- DD-credit-card-expiry-date: The date on the credit card when it will get expired; format MM/YY
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

-- Helper function to check if a string is a valid MM/YY format
def isMMYY (s : String) : Bool :=
  s.length = 5 ∧
  s.toList.all (fun c => c.isDigit) ∧
  (s.toList.drop 2).all (fun c => c.isDigit) ∧
  (s.toList.take 2).all (fun c => c.isDigit)

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔ isMMYY i.raw

example : Spec.pre { raw := "12/23" } ∧ Spec.post { raw := "12/23" } { valid := false } := by
  unfold Spec; decide
