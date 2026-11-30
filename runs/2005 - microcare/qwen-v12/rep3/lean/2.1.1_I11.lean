import ContractForge
open ContractForge

-- 2.1.1/I11: The quarantined forms will be sent back to the VSP for verification, if the VSP returns the claim with satisfactory details, the claims will be entered on to the system, in the following month's batch.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  forms : List String
  month  : Nat
  deriving DecidableEq, Repr

structure Output where
  claims : List String
  month   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.forms.length > 0
  post := fun i o => o.month = i.month + 1 ∧
                     (o.claims.length = i.forms.length ∧
                      ∀ f ∈ i.forms, o.claims.contains f) ∧
                     (o.month = i.month + 1 →
                      ∃ vspResult : String, vspResult ≠ "" ∧
                      (o.claims.contains vspResult ↔
                       ∃ f ∈ i.forms, f = vspResult))

example : Spec.pre { forms := ["form1", "form2"], month := 1 } ∧
          Spec.post { forms := ["form1", "form2"], month := 1 }
                    { claims := ["form1", "form2"], month := 2 } := by
  unfold Spec; decide
