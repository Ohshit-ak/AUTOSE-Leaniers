import ContractForge
open ContractForge

-- 5.1/R5: The system shall be able to search for a specified product in less than 1 second.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  product : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.product ≠ ""
  post := fun i o => o.results.length ≤ 100 ∧
                     o.elapsedMicros < 1000000

example : Spec.pre { product := "laptop" } ∧
          Spec.post { product := "laptop", results := ["Product A", "Product B"], elapsedMicros := 900000 } := by
  unfold Spec; decide
