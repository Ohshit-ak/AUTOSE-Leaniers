import ContractForge
open ContractForge

-- 5.1/S6: The VCD should encompass this change.
-- compiles: True · rejects_bad_example: True · checked: True

structure Change where
  name   : String
  details : String
  deriving DecidableEq, Repr

structure VCD where
  changes : List Change
  deriving DecidableEq, Repr

structure Input where
  vcd : VCD
  newChange : Change
  deriving DecidableEq, Repr

structure Output where
  vcd : VCD
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcd.changes.Nodup
  post := fun i o => o.vcd.changes = i.vcd.changes ++ [i.newChange]

example : Spec.pre { vcd := { changes := [] }, newChange := { name := "New Feature", details := "Add a new feature to the system" } } ∧
          Spec.post { vcd := { changes := [] }, newChange := { name := "New Feature", details := "Add a new feature to the system" } }
                    { vcd := { changes := [{ name := "New Feature", details := "Add a new feature to the system" }] } } := by
  unfold Spec; decide
