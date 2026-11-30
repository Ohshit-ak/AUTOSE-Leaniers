import ContractForge
open ContractForge

-- 4.4.1/S5: The conformance to PEPPOL's WP2 interoperability standards will be approached by following the project agreed roadmap that includes the design and management of a dynamic knowledge base, known as the pre-VCD mapping tool and by implementing VCD services that conform to a multi-stage approach.

-- L0 spec

structure Input where
  preVCDMappingTool : String
  vcdServices       : List String
  deriving DecidableEq, Repr

structure Output where
  conformance        : Bool
  preVCDMappingTool  : String
  vcdServices        : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.preVCDMappingTool ≠ "" ∧ i.vcdServices.Nodup
  post := fun i o => o.conformance = true ↔
    (o.preVCDMappingTool = i.preVCDMappingTool) ∧
    (o.vcdServices = i.vcdServices)

example : Spec.pre { preVCDMappingTool := "PEPPOL WP2", vcdServices := ["Service1", "Service2"] } ∧
          Spec.post { preVCDMappingTool := "PEPPOL WP2", vcdServices := ["Service1", "Service2"] }
                    { conformance := true, preVCDMappingTool := "PEPPOL WP2", vcdServices := ["Service1", "Service2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { conformance := true, preVCDMappingTool := x.preVCDMappingTool, vcdServices := x.vcdServices }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
