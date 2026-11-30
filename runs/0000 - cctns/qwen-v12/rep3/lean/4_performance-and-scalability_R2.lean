import ContractForge
open ContractForge

-- 4/performance-and-scalability/R2: The System must be able to perform a simple search within 5-8 seconds and a advanced search (multiple search criteria) within 10-15 seconds regardless of the storage capacity or number of cases in the system. In this context, performing a search means returning a result list. It does not include retrieving the records themselves.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  query          : String
  items          : List String
  deriving DecidableEq, Repr

structure Output where
  results        : List String
  elapsedMicros  : Nat
  operation      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.operation = "perform a simple search" ↔
                     (o.elapsedMicros ≤ 8000000) ∧
                     o.results.length ≤ i.items.length ∧
                     o.elapsedMicros ≤ 15000000

example : Spec.pre { query := "cats", items := ["cat1", "cat2", "cat3"] } ∧
          Spec.post { query := "cats", items := ["cat1", "cat2", "cat3"] }
                    { results := ["cat1", "cat2", "cat3"], elapsedMicros := 7000000, operation := "perform a simple search" } := by
  unfold Spec; decide
