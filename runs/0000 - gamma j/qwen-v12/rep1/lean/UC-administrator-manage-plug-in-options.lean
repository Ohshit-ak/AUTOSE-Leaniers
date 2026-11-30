import ContractForge
open ContractForge

-- UC-administrator-manage-plug-in-options: Manage Plug-in Options: Make changes to an installed plug-in.
-- compiles: True · rejects_bad_example: None · checked: False

structure PlugInOption where
  name   : String
  value  : String
  deriving DecidableEq, Repr

structure Input where
  options : List PlugInOption
  deriving DecidableEq, Repr

structure Output where
  options : List PlugInOption
  confirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.options.Nodup
  post := fun i o => o.confirmed = true ∧
                     (∀ opt ∈ i.options, ∃ new_opt ∈ o.options, new_opt.name = opt.name ∧
                      (new_opt.value = opt.value ∨
                       (opt.value ≠ new_opt.value ∧ new_opt.value ≠ ""))) ∧
                     o.options.length = i.options.length

example : Spec.pre { options := [{ name := "option1", value := "true" },
                                  { name := "option2", value := "false" }] } ∧
          Spec.post { options := [{ name := "option1", value := "true" },
                                   { name := "option2", value := "true" }] }
                    { confirmed := true, options := [{ name := "option1", value := "true" },
                                                     { name := "option2", value := "true" }] } := by
  unfold Spec; decide
