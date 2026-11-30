import ContractForge
open ContractForge

-- 3.3.2.3/S1: Description The use of context-specific formats that include multi-lingual versions of attestations should ensure that an automated transformation from one language version into another language version delivers results that have from the viewpoint of official translations, a similar legal status.
-- compiles: True · rejects_bad_example: None · checked: False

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
    (i.sourceLang = "en" ∧ i.targetLang = "fr" → o.transformed.toList.all (fun c => c.isAlphanum) = true) ∧
    (i.sourceLang = "fr" ∧ i.targetLang = "en" → o.transformed.toList.all (fun c => c.isAlphanum) = true) ∧
    (i.sourceLang = "en" ∧ i.targetLang = "es" → o.transformed.toList.all (fun c => c.isAlphanum) = true) ∧
    (i.sourceLang = "es" ∧ i.targetLang = "en" → o.transformed.toList.all (fun c => c.isAlphanum) = true)

example : Spec.pre { attestation := "This is an attestation.", sourceLang := "en", targetLang := "fr" } ∧ Spec.post { attestation := "This is an attestation.", sourceLang := "en", targetLang := "fr" } { transformed := "Ceci est une attestation.", legalStatus := false } := by
  unfold Spec; decide
