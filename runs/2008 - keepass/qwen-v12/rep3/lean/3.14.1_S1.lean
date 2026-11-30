import ContractForge
open ContractForge

-- 3.14.1/S1: The user can select between a number of translations that are available at KeePass website.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  availableLanguages : List String
  selectedLanguage   : String
  deriving DecidableEq, Repr

structure Output where
  selectedLanguage   : String
  availableLanguages : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedLanguage ∈ i.availableLanguages
  post := fun i o => o.selectedLanguage = i.selectedLanguage ∧
                     o.availableLanguages = i.availableLanguages

example : Spec.pre { availableLanguages := ["en", "fr", "es"], selectedLanguage := "fr" } ∧
          Spec.post { availableLanguages := ["en", "fr", "es"], selectedLanguage := "fr" }
                    { selectedLanguage := "fr", availableLanguages := ["en", "fr", "es"] } := by
  unfold Spec; decide
