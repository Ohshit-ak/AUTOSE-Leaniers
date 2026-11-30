import ContractForge
open ContractForge

-- 5.3/R3: The system shall encrypt all customer data in database.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  customerData : List String
  deriving DecidableEq, Repr

structure Output where
  encryptedData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.encryptedData.length = i.customerData.length ∧
                     ∀ s ∈ i.customerData, s ≠ "" →
                     o.encryptedData.contains (s加密) = true

example : Spec.pre { customerData := ["name", "email", "address"] } ∧
          Spec.post { customerData := ["name", "email", "address"] }
                     { encryptedData := ["name加密", "email加密", "address加密"] } := by
  unfold Spec; decide
