import ContractForge
open ContractForge

-- 3.2.4.9/S11: Instead such an attestation can be included into VCD stages 3 and 4 if it is sufficiently described through context specific data in multilingual versions (e.g.

-- L0 spec

structure Input where
  attestation : String
  contextData : List String
  language : String
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.language ≠ "" ∧ i.contextData ≠ []
  post := fun i o => (o.included = true ↔
    i.language = "en" ∧
    i.contextData.any (fun c => c = i.attestation) = true)

example : Spec.pre { attestation := "Example Attestation", contextData := ["Example", "Attestation", "Example Attestation"], language := "en" } ∧
          Spec.post { attestation := "Example Attestation", contextData := ["Example", "Attestation", "Example Attestation"], language := "en" }
                    { included := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { included := decide (x.language = "en" ∧
    x.contextData.any (fun c => c = x.attestation) = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
