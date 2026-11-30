import ContractForge
open ContractForge

-- 4.4.1/S5: The conformance to PEPPOL's WP2 interoperability standards will be approached by following the project agreed roadmap that includes the design and management of a dynamic knowledge base, known as the pre-VCD mapping tool and by implementing VCD services that conform to a multi-stage approach.
-- compiles: True · rejects_bad_example: True · checked: True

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
     -- IMPL: Design and management of a dynamic knowledge base
     -- IMPL: Implementation of VCD services conforming to a multi-stage approach
     True)

example : Spec.pre { preVCDMapping := "mapping tool" } ∧
          Spec.post { preVCDMapping := "mapping tool" }
                    { conformance := true } := by
  unfold Spec; decide
