import ContractForge
open ContractForge

-- 4.3.6.6: The driver shall have the possibility to select the language, this does not concern non pre-defined texts sent from the trackside.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  selectedLanguage : String
  deriving DecidableEq, Repr

structure Output where
  indicationDisplayed : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedLanguage ≠ ""
  post := fun i o => o.indicationDisplayed = i.selectedLanguage ∧
                     (o.indicationDisplayed = "default" →
                      o.indicationDisplayed ≠ "non pre-defined text from trackside")

example : Spec.pre { selectedLanguage := "English" } ∧
          Spec.post { selectedLanguage := "English" }
                    { indicationDisplayed := "English" } := by
  unfold Spec; decide
