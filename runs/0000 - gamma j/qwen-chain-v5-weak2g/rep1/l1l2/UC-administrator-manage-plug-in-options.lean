import ContractForge
open ContractForge

-- UC-administrator-manage-plug-in-options: Manage Plug-in Options: Make changes to an installed plug-in.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { plugInOptions := x.plugInOptions.filter (fun opt => opt.enabled) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
