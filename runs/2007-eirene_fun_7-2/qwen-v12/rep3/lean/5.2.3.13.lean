import ContractForge
open ContractForge

-- 5.2.3.13: 5.2.3.13 By default, prompts and information shall be displayed in the language selected by the train owner (as stored within the system). (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainOwnerLanguage : String
  promptInfo         : String
  deriving DecidableEq, Repr

structure Output where
  displayedLanguage : String
  displayedInfo    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainOwnerLanguage ≠ ""
  post := fun i o => o.displayedLanguage = i.trainOwnerLanguage ∧
                     o.displayedInfo = i.promptInfo

example : Spec.pre { trainOwnerLanguage := "English", promptInfo := "Welcome to the cab radio." } ∧
          Spec.post { trainOwnerLanguage := "English", promptInfo := "Welcome to the cab radio." }
                    { displayedLanguage := "English", displayedInfo := "Welcome to the cab radio." } := by
  unfold Spec; decide
