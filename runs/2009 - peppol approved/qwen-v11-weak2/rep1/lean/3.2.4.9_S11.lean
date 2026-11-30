import ContractForge
open ContractForge

-- 3.2.4.9/S11: Instead such an attestation can be included into VCD stages 3 and 4 if it is sufficiently described through context specific data in multilingual versions (e.g.
-- compiles: False · rejects_bad_example: None · checked: False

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
  post := fun i o => o.included = true ↔
    (∃ c ∈ i.contextData, c.contains i.attestation) ∧
    i.language = "en" ∨
    i.language = "fr" ∨
    i.language = "de" ∨
    i.language = "es" ∨
    i.language = "it"

example : Spec.pre { attestation := "This is an attestation", contextData := ["This is an attestation in English", "Ceci est une attestation en français"], language := "en" } ∧
          Spec.post { attestation := "This is an attestation", contextData := ["This is an attestation in English", "Ceci est une attestation en français"], language := "en" }
                    { included := true } := by
  unfold Spec; decide
