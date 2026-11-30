import ContractForge
open ContractForge

-- 3.3.2.4/S3: If an economic operator decides to participate in a particular procurement procedure he can directly retrieve the relevant criteria by using the information published in the contract notice.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  contractNotice : String
  deriving DecidableEq, Repr

structure Output where
  criteria : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.contractNotice ≠ ""
  post := fun i o => o.criteria.length > 0 ∧
                     (∀ c ∈ o.criteria, c ∈ i.contractNotice)

example : Spec.pre { contractNotice := "Criteria for procurement: quality, price, delivery time." } ∧
          Spec.post { contractNotice := "Criteria for procurement: quality, price, delivery time." }
                    { criteria := ["quality", "price", "delivery time"] } := by
  unfold Spec; decide
