import ContractForge
open ContractForge

-- 5.2.1/S19: Structural data of evidence will provide guidance for foreign contracting authorities to understand the evidences contained within a VCD and they can trust that general information since it is provided by national VCD service providers that take the role of trusted parties.

-- L0 spec

structure Input where
  vcdServiceProvider : String
  evidence           : String
  deriving DecidableEq, Repr

structure Output where
  trusted           : Bool
  guidanceProvided  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcdServiceProvider ≠ "" ∧ i.evidence ≠ ""
  post := fun i o => (o.trusted = true ↔ i.vcdServiceProvider = "trustedParty") ∧
                     (o.guidanceProvided = true ↔
                      i.evidence.toList.all (fun c => c.isAlphanum) = true)

example : Spec.pre { vcdServiceProvider := "trustedParty", evidence := "abc123" } ∧
          Spec.post { vcdServiceProvider := "trustedParty", evidence := "abc123" }
                    { trusted := true, guidanceProvided := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { trusted := decide (x.vcdServiceProvider = "trustedParty"),
    guidanceProvided := decide (x.evidence.toList.all (fun c => c.isAlphanum) = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
