import ContractForge
open ContractForge

-- 4.4.1/S5: The conformance to PEPPOL's WP2 interoperability standards will be approached by following the project agreed roadmap that includes the design and management of a dynamic knowledge base, known as the pre-VCD mapping tool and by implementing VCD services that conform to a multi-stage approach.
-- compiles: True · rejects_bad_example: True · checked: True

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
