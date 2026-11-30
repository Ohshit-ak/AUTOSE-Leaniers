import ContractForge
open ContractForge

-- UC-administrator-manage-plug-in-options: Manage Plug-in Options: Make changes to an installed plug-in.
-- compiles: True · rejects_bad_example: True · checked: True

structure PluginOption where
  name : String
  value : String
  deriving DecidableEq, Repr

structure Input where
  pluginName : String
  options    : List PluginOption
  confirming : Bool
  deriving DecidableEq, Repr

structure Output where
  pluginName : String
  options    : List PluginOption
  confirming : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.pluginName ≠ ""
  post := fun i o => o.pluginName = i.pluginName ∧
                     o.options.length = i.options.length ∧
                     (∀ opt ∈ i.options, ∃ newOpt ∈ o.options, newOpt.name = opt.name ∧
                      newOpt.value = opt.value) ∧
                     o.confirming = true

example : Spec.pre { pluginName := "example", options := [{ name := "opt1", value := "val1" }],
                     confirming := true } ∧
          Spec.post { pluginName := "example", options := [{ name := "opt1", value := "val1" }],
                      confirming := true }
                    { pluginName := "example", options := [{ name := "opt1", value := "val1" }],
                      confirming := true } := by
  unfold Spec; decide
