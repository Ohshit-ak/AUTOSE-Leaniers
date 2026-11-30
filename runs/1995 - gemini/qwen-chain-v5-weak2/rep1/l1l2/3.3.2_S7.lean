import ContractForge
open ContractForge

-- 3.3.2/S7: Microprocessor software in particular tends to contain hardware specific software, though one should try to keep it as hardware independent as possible, isolating different software layers.

-- L0 spec

structure HardwareLayer where
  model : String
  version : String
  deriving DecidableEq, Repr

structure SoftwareLayer where
  layerName : String
  dependencies : List HardwareLayer
  deriving DecidableEq, Repr

structure Input where
  hardwareLayers : List HardwareLayer
  softwareLayers : List SoftwareLayer
  deriving DecidableEq, Repr

structure Output where
  hardwareLayers : List HardwareLayer
  softwareLayers : List SoftwareLayer
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.hardwareLayers.Nodup
  post := fun i o => o.hardwareLayers = i.hardwareLayers ∧
                     o.softwareLayers.map (fun sl => sl.dependencies) = i.softwareLayers.map (fun sl => sl.dependencies)

example : Spec.pre { hardwareLayers := [{ model := "M1", version := "V1" }],
                     softwareLayers := [{ layerName := "Layer1", dependencies := [{ model := "M1", version := "V1" }] }] } ∧
          Spec.post { hardwareLayers := [{ model := "M1", version := "V1" }],
                      softwareLayers := [{ layerName := "Layer1", dependencies := [{ model := "M1", version := "V1" }] }] }
                    { hardwareLayers := [{ model := "M1", version := "V1" }],
                      softwareLayers := [{ layerName := "Layer1", dependencies := [{ model := "M1", version := "V1" }] }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { hardwareLayers := x.hardwareLayers,
    softwareLayers := x.softwareLayers.map (fun sl => { layerName := sl.layerName, dependencies := sl.dependencies }) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
