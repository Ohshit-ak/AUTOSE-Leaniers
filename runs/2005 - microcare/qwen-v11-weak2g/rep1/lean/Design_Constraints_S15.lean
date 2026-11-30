import ContractForge
open ContractForge

-- Design Constraints/S15: The allowed users only can able to Add, Modify or delete the VSP master information including payment terms.
-- compiles: True · rejects_bad_example: True · checked: True

structure VSP where
  name    : String
  paymentTerms : String
  deriving DecidableEq, Repr

structure Input where
  vsp : VSP
  action : String
  deriving DecidableEq, Repr

structure Output where
  vsp : VSP
  action : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action ∈ ["Add", "Modify", "Delete"]
  post := fun i o => 
    (o.action = i.action ∧
     (o.action = "Add" → o.vsp.name ≠ "" ∧ o.vsp.paymentTerms ≠ "") ∧
     (o.action = "Modify" → o.vsp = i.vsp ∧ o.vsp.name ≠ "" ∧ o.vsp.paymentTerms ≠ "") ∧
     (o.action = "Delete" → o.vsp = { name := "", paymentTerms := "" }))

example : Spec.pre { vsp := { name := "VSP1", paymentTerms := "30 days" }, action := "Modify" } ∧
          Spec.post { vsp := { name := "VSP1", paymentTerms := "30 days" }, action := "Modify" }
                    { vsp := { name := "VSP1", paymentTerms := "30 days" }, action := "Modify" } := by
  unfold Spec; decide
