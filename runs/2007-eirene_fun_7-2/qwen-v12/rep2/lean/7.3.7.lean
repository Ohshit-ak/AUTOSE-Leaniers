import ContractForge
open ContractForge

-- 7.3.7: 7.3.7 It should be possible for a user to change the battery without the use of tools. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  battery_installed : Bool
  deriving DecidableEq, Repr

structure Output where
  battery_installed : Bool
  tool_used         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.battery_installed
  post := fun i o => o.battery_installed = i.battery_installed ∧
                     (o.tool_used = false ↔ o.battery_installed = true)

example : Spec.pre { battery_installed := true } ∧
          Spec.post { battery_installed := true }
                     { battery_installed := true, tool_used := false } := by
  unfold Spec; decide
