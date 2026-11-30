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
                     (i.month < 11 ∧
                      ∃ details : String, details.all (fun c => c.isAlnum) = true ∧
                      ∃ j ∈ i.claims, details.all (fun c => c = j) = true)

example : Spec.pre { claims := ["C1", "C2"], month := 10 } ∧
          Spec.post { claims := ["C1", "C2"], month := 10 }
                    { claims := ["C1", "C2"], month := 11 } := by
  unfold Spec; decide
