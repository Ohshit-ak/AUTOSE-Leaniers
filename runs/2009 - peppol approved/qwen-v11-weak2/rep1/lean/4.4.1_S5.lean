import ContractForge
open ContractForge

-- 4.4.1/S5: The conformance to PEPPOL's WP2 interoperability standards will be approached by following the project agreed roadmap that includes the design and management of a dynamic knowledge base, known as the pre-VCD mapping tool and by implementing VCD services that conform to a multi-stage approach.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  preVCDMapping : String
  deriving DecidableEq, Repr

structure Output where
  conformance : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.conformance = true ↔
    (i.preVCDMapping ≠ "" ∧
     -- The pre-VCD mapping tool is dynamic and managed according to the project roadmap
     i.preVCDMapping.contains "dynamic" ∧
     i.preVCDMapping.contains "knowledge base" ∧
     i.preVCDMapping.contains "pre-VCD mapping tool" ∧
     -- VCD services are implemented in a multi-stage approach
     i.preVCDMapping.contains "multi-stage approach")

example : Spec.pre { preVCDMapping := "" } ∧ Spec.post { preVCDMapping := "" } { conformance := false } := by
  unfold Spec; decide
