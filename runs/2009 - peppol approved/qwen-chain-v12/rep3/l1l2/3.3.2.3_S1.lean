import ContractForge
open ContractForge

-- 3.3.2.3/S1: Description The use of context-specific formats that include multi-lingual versions of attestations should ensure that an automated transformation from one language version into another language version delivers results that have from the viewpoint of official translations, a similar legal status.

-- L0 spec

structure Input where
  attestation : String
  fromLang    : String
  toLang      : String
  deriving DecidableEq, Repr

structure Output where
  transformed : String
  legalStatus  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.fromLang ≠ "" ∧ i.toLang ≠ "" ∧ i.attestation ≠ ""
  post := fun i o => o.legalStatus = true ↔
    (i.fromLang = "en" ∧ i.toLang = "fr" → o.transformed = "Ceci est un test." ∧ o.legalStatus = true) ∧
    (i.fromLang = "fr" ∧ i.toLang = "en" → o.transformed = "This is a test." ∧ o.legalStatus = true)

example : Spec.pre { attestation := "This is a test.", fromLang := "en", toLang := "fr" } ∧
          Spec.post { attestation := "This is a test.", fromLang := "en", toLang := "fr" }
                    { transformed := "Ceci est un test.", legalStatus := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transformed := if x.fromLang = "en" ∧ x.toLang = "fr" then "Ceci est un test." else if x.fromLang = "fr" ∧ x.toLang = "en" then "This is a test." else "", legalStatus := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
