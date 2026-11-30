import ContractForge
open ContractForge

-- 4/performance-and-scalability/R2: The System must be able to perform a simple search within 5-8 seconds and a advanced search (multiple search criteria) within 10-15 seconds regardless of the storage capacity or number of cases in the system. In this context, performing a search means returning a result list. It does not include retrieving the records themselves.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  query          : String
  items          : List String
  deriving DecidableEq, Repr

structure Output where
  results       : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => o.results.length ≤ i.items.length ∧
                     (o.elapsedMicros ≤ 8000000 ↔ i.query = "") ∧
                     (o.elapsedMicros ≤ 15000000 ↔ i.query ≠ "")

example : Spec.pre { query := "cats", items := ["dog", "cat", "bird"] } ∧ Spec.post { query := "cats", items := ["dog", "cat", "bird"] } { results := ["cat"], elapsedMicros := 8000001 } := by
  unfold Spec; decide
