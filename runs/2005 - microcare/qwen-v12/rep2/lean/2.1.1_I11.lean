import ContractForge
open ContractForge

-- 2.1.1/I11: The quarantined forms will be sent back to the VSP for verification, if the VSP returns the claim with satisfactory details, the claims will be entered on to the system, in the following month's batch.
-- compiles: True · rejects_bad_example: True · checked: True

structure Claim where
  formId : Nat
  details : String
  status : String
  deriving DecidableEq, Repr

structure Input where
  quarantinedForms : List Claim
  deriving DecidableEq, Repr

structure Output where
  verifiedClaims : List Claim
  batch : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.quarantinedForms.Nodup
  post := fun i o => 
    (∀ c ∈ o.verifiedClaims, c ∈ i.quarantinedForms ∧ c.status = "verified") ∧
    o.batch = i.quarantinedForms.length + 1 ∧
    (∀ c ∈ i.quarantinedForms, c.status = "verified" → c ∈ o.verifiedClaims)

example : Spec.pre { quarantinedForms := [{ formId := 1, details := "detail1", status := "verified" },
                                          { formId := 2, details := "detail2", status := "rejected" }] } ∧
          Spec.post { quarantinedForms := [{ formId := 1, details := "detail1", status := "verified" },
                                            { formId := 2, details := "detail2", status := "rejected" }] }
                    { verifiedClaims := [{ formId := 1, details := "detail1", status := "verified" }],
                      batch := 3 } := by
  unfold Spec; decide
