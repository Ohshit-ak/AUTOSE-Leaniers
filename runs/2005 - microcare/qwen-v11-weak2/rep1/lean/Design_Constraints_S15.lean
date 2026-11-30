import ContractForge
open ContractForge

-- Design Constraints/S15: The allowed users only can able to Add, Modify or delete the VSP master information including payment terms.
-- compiles: False · rejects_bad_example: None · checked: False

structure VSP where
  name    : String
  terms   : String
  deriving DecidableEq, Repr

structure Input where
  vsp     : Option VSP
  action  : String
  deriving DecidableEq, Repr

structure Output where
  vsp     : Option VSP
  action  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action ∈ ["Add", "Modify", "Delete"]
  post := fun i o => (o.action = i.action) ∧
                     (o.vsp = i.vsp ∨
                      (o.action = "Add" → o.vsp.isSome ∧ o.vsp.getD VSP.default) ∧
                      (o.action = "Modify" → o.vsp = i.vsp ∨ o.vsp.isSome ∧
                       (o.vsp.getD VSP.default).name = (i.vsp.getD VSP.default).name ∧
                       (o.vsp.getD VSP.default).terms ≠ (i.vsp.getD VSP.default).terms) ∧
                      (o.action = "Delete" → o.vsp = i.vsp ∧ o.vsp.isNone))

example : Spec.pre { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" } ∧
          Spec.post { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" }
                     { vsp := some { name := "VSP1", terms := "60 days" }, action := "Modify" } := by
  unfold Spec; decide
