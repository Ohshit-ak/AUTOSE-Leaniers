import ContractForge
open ContractForge

-- UC-administrator-manage-plug-in-options: Manage Plug-in Options: Make changes to an installed plug-in.
-- compiles: True · rejects_bad_example: True · checked: True

structure PlugInOption where
  name   : String
  value  : String
  enabled : Bool
  deriving DecidableEq, Repr

structure Input where
  plugInOptions : List PlugInOption
  deriving DecidableEq, Repr

structure Output where
  plugInOptions : List PlugInOption
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.plugInOptions.Nodup
  post := fun i o => o.plugInOptions = i.plugInOptions.filter (fun opt => opt.enabled)

example : Spec.pre { plugInOptions := [{ name := "opt1", value := "val1", enabled := true },
                                        { name := "opt2", value := "val2", enabled := false }] } ∧
          Spec.post { plugInOptions := [{ name := "opt1", value := "val1", enabled := true },
                                         { name := "opt2", value := "val2", enabled := false }] }
                    { plugInOptions := [{ name := "opt1", value := "val1", enabled := true }] } := by
  unfold Spec; decide
