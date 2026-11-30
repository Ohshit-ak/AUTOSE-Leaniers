import ContractForge
open ContractForge

-- 5.3/R3: The system shall encrypt all customer data in database.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  customerData : List String
  deriving DecidableEq, Repr

structure Output where
  customerData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customerData.all (fun s => s.toList.all (fun c => c.isAlphanum = true))
  post := fun i o => o.customerData = i.customerData.map (fun s => "encrypted_" ++ s)

example : Spec.pre { customerData := ["abc123", "def456"] } ∧
          Spec.post { customerData := ["abc123", "def456"] }
                    { customerData := ["encrypted_abc123", "encrypted_def456"] } := by
  unfold Spec; decide
