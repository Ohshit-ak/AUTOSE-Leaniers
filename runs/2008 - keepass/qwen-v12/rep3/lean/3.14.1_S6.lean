import ContractForge
open ContractForge

-- 3.14.1/S6: Doing this he will be transferred at KeePass website and choose the language he wants for downloading.
-- compiles: True · rejects_bad_example: False · checked: False

structure Input where
  language : String
  deriving DecidableEq, Repr

structure Output where
  transferred : Bool
  languageChosen : Bool
  language : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.language ≠ ""
  post := fun i o => (o.transferred = true ↔ i.language = "KeePass") ∧
                     (o.languageChosen = true ↔
                      (i.language = "en" → o.language = "English") ∧
                      (i.language = "fr" → o.language = "French") ∧
                      (i.language = "es" → o.language = "Spanish") ∧
                      (i.language = "de" → o.language = "German") ∧
                      (i.language = "it" → o.language = "Italian") ∧
                      (i.language = "ru" → o.language = "Russian"))

example : Spec.pre { language := "en" } ∧ Spec.post { language := "en" } { transferred := false, languageChosen := true, language := "English" } := by
  unfold Spec; decide
