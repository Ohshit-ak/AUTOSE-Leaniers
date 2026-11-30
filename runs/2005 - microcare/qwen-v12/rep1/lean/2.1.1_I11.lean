import ContractForge
open ContractForge

-- 2.1.1/I11: The quarantined forms will be sent back to the VSP for verification, if the VSP returns the claim with satisfactory details, the claims will be entered on to the system, in the following month's batch.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  claims : List String
  month   : Nat
  deriving DecidableEq, Repr

structure Output where
  claims : List String
  month   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.month < 12
  post := fun i o => (o.month = i.month + 1 ∧
                      o.claims.length = i.claims.length ∧
                      ∀ c ∈ i.claims, o.claims.contains c) ↔
                     (∃ m, m.month < 12 ∧
                         m.claims.length = i.claims.length ∧
                         ∀ c ∈ i.claims, m.claims.contains c ∧
                         m.month + 1 = i.month)

example : Spec.pre { claims := ["claim1", "claim2"], month := 10 } ∧
          Spec.post { claims := ["claim1", "claim2"], month := 10 }
                    { claims := ["claim1", "claim2"], month := 11 } := by
  unfold Spec; decide
