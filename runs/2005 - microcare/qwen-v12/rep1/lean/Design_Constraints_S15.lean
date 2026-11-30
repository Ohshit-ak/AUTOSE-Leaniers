import ContractForge
open ContractForge

-- Design Constraints/S15: The allowed users only can able to Add, Modify or delete the VSP master information including payment terms.
-- compiles: True · rejects_bad_example: None · checked: True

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
                      (o.action = "Add" → o.vsp.isSome ∧ o.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (o.action = "Modify" → o.vsp.isSome ∧ o.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (o.action = "Delete" → o.vsp.isNone))

example : Spec.pre { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" } ∧
          Spec.post { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" }
                    { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" } := by
  unfold Spec; decide
