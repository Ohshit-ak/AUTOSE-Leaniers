import ContractForge
open ContractForge

-- UC-administrator-manage-plug-in-options: Manage Plug-in Options: Make changes to an installed plug-in.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { pluginName := x.pluginName,
    options := x.options.map (fun opt => { name := opt.name, value := opt.value }),
    confirming := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
