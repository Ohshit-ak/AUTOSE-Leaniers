import ContractForge
open ContractForge

-- 3.3.2.3/S1: Description The use of context-specific formats that include multi-lingual versions of attestations should ensure that an automated transformation from one language version into another language version delivers results that have from the viewpoint of official translations, a similar legal status.
-- compiles: True · rejects_bad_example: True · checked: True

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
  post := fun i o => o.legalStatus ↔
    (i.fromLang = "en" ∧ i.toLang = "fr" → o.transformed = "fr_" ++ i.attestation ∧ o.legalStatus = true) ∧
    (i.fromLang = "fr" ∧ i.toLang = "en" → o.transformed = "en_" ++ i.attestation ∧ o.legalStatus = true) ∧
    (i.fromLang = "en" ∧ i.toLang = "es" → o.transformed = "es_" ++ i.attestation ∧ o.legalStatus = true) ∧
    (i.fromLang = "es" ∧ i.toLang = "en" → o.transformed = "en_" ++ i.attestation ∧ o.legalStatus = true)

example : Spec.pre { attestation := "Sample attestation", fromLang := "en", toLang := "fr" } ∧
          Spec.post { attestation := "Sample attestation", fromLang := "en", toLang := "fr" }
                    { transformed := "fr_Sample attestation", legalStatus := true } := by
  unfold Spec; decide
