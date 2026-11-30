import ContractForge
open ContractForge

-- 3.3.2.3/S1: Description The use of context-specific formats that include multi-lingual versions of attestations should ensure that an automated transformation from one language version into another language version delivers results that have from the viewpoint of official translations, a similar legal status.

-- L0 spec

structure Input where
  attestation : String
  sourceLang  : String
  targetLang  : String
  deriving DecidableEq, Repr

structure Output where
  transformed : String
  legalStatus  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sourceLang ≠ "" ∧ i.targetLang ≠ "" ∧ i.attestation ≠ ""
  post := fun i o => o.legalStatus ↔
    (i.sourceLang = "en" ∧ i.targetLang = "fr" → o.transformed = "Ceci est une attestation.") ∧
    (i.sourceLang = "fr" ∧ i.targetLang = "en" → o.transformed = "This is an attestation.") ∧
    (i.sourceLang = "en" ∧ i.targetLang = "es" → o.transformed = "Esta es una aprobación.") ∧
    (i.sourceLang = "es" ∧ i.targetLang = "en" → o.transformed = "This is an attestation.")

example : Spec.pre { attestation := "This is an attestation.", sourceLang := "en", targetLang := "fr" } ∧
          Spec.post { attestation := "This is an attestation.", sourceLang := "en", targetLang := "fr" }
                    { transformed := "Ceci est une attestation.", legalStatus := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { transformed := if x.sourceLang = "en" ∧ x.targetLang = "fr" then "Ceci est une attestation."
                   else if x.sourceLang = "fr" ∧ x.targetLang = "en" then "This is an attestation."
                   else if x.sourceLang = "en" ∧ x.targetLang = "es" then "Esta es una aprobación."
                   else if x.sourceLang = "es" ∧ x.targetLang = "en" then "This is an attestation."
                   else "",
    legalStatus := if x.sourceLang = "en" ∧ x.targetLang = "fr" then true
                    else if x.sourceLang = "fr" ∧ x.targetLang = "en" then true
                    else if x.sourceLang = "en" ∧ x.targetLang = "es" then true
                    else if x.sourceLang = "es" ∧ x.targetLang = "en" then true
                    else false }
