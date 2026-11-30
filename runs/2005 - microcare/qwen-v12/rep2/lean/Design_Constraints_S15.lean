import ContractForge
open ContractForge

-- Design Constraints/S15: The allowed users only can able to Add, Modify or delete the VSP master information including payment terms.
-- compiles: False · rejects_bad_example: None · checked: False

structure VSP where
  name    : String
  paymentTerms : String
  deriving DecidableEq, Repr

structure Input where
  vsp       : Option VSP
  action    : String
  name      : String
  paymentTerms : String
  deriving DecidableEq, Repr

structure Output where
  vsp       : Option VSP
  action    : String
  name      : String
  paymentTerms : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action ∈ ["Add", "Modify", "Delete"]
  post := fun i o => 
    (o.action = i.action ∧
     (o.vsp = i.vsp ∧
      (o.name = i.name ∧
       o.paymentTerms = i.paymentTerms)) ∧
     (o.action = "Add" → o.vsp.isNone) ∧
     (o.action = "Modify" → o.vsp.isSome) ∧
     (o.action = "Delete" → o.vsp.isSome ∧ o.vsp.getD.name = i.name))

example : Spec.pre { vsp := none, action := "Add", name := "VSP1", paymentTerms := "30 days" } ∧
          Spec.post { vsp := none, action := "Add", name := "VSP1", paymentTerms := "30 days" }
                    { vsp := none, action := "Add", name := "VSP1", paymentTerms := "30 days" } := by
  unfold Spec; decide

example : Spec.pre { vsp := some { name := "VSP1", paymentTerms := "30 days" }, action := "Modify", name := "VSP1", paymentTerms := "60 days" } ∧
          Spec.post { vsp := some { name := "VSP1", paymentTerms := "30 days" }, action := "Modify", name := "VSP1", paymentTerms := "60 days" }
                    { vsp := some { name := "VSP1", paymentTerms := "60 days" }, action := "Modify", name := "VSP1", paymentTerms := "60 days" } := by
  unfold Spec; decide

example : Spec.pre { vsp := some { name := "VSP1", paymentTerms := "30 days" }, action := "Delete", name := "VSP1", paymentTerms := "30 days" } ∧
          Spec.post { vsp := some { name := "VSP1", paymentTerms := "30 days" }, action := "Delete", name := "VSP1", paymentTerms := "30 days" }
                    { vsp := none, action := "Delete", name := "VSP1", paymentTerms := "30 days" } := by
  unfold Spec; decide
