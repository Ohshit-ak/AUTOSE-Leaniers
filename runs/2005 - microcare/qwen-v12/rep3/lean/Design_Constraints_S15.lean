import ContractForge
open ContractForge

-- Design Constraints/S15: The allowed users only can able to Add, Modify or delete the VSP master information including payment terms.
-- compiles: True · rejects_bad_example: True · checked: True

structure VSPInfo where
  name     : String
  paymentTerms : String
  deriving DecidableEq, Repr

structure Input where
  vspInfo : VSPInfo
  action  : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  vspInfo : VSPInfo
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action = "add" ∨ i.action = "modify" ∨ i.action = "delete"
  post := fun i o => o.success ↔
    (i.action = "add" → o.vspInfo.name ≠ "" ∧ o.vspInfo.paymentTerms ≠ "")
    ∧
    (i.action = "modify" → o.vspInfo.name = i.vspInfo.name ∧ o.vspInfo.paymentTerms = i.vspInfo.paymentTerms)
    ∧
    (i.action = "delete" → o.vspInfo.name = i.vspInfo.name ∧ o.vspInfo.paymentTerms = i.vspInfo.paymentTerms)

example : Spec.pre { vspInfo := { name := "VSP1", paymentTerms := "30 days" }, action := "modify" } ∧
          Spec.post { vspInfo := { name := "VSP1", paymentTerms := "30 days" }, action := "modify" }
                    { success := true, vspInfo := { name := "VSP1", paymentTerms := "30 days" } } := by
  unfold Spec; decide
