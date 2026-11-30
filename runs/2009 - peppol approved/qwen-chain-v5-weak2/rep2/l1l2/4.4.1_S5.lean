import ContractForge
open ContractForge

-- 4.4.1/S5: The conformance to PEPPOL's WP2 interoperability standards will be approached by following the project agreed roadmap that includes the design and management of a dynamic knowledge base, known as the pre-VCD mapping tool and by implementing VCD services that conform to a multi-stage approach.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { conformance := decide ((x.preVCDMapping ≠ "" ∧
     
     x.preVCDMapping.contains "dynamic" ∧
     x.preVCDMapping.contains "knowledge base" ∧
     x.preVCDMapping.contains "pre-VCD mapping tool" ∧
     
     x.preVCDMapping.contains "multi-stage approach")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
