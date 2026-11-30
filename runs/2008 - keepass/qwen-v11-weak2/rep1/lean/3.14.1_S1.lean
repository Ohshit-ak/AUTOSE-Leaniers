import ContractForge
open ContractForge

-- 3.14.1/S1: The user can select between a number of translations that are available at KeePass website.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  translations : List String
  deriving DecidableEq, Repr

structure Output where
  selectedTranslation : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.translations.Nodup
  post := fun i o => o.selectedTranslation ∈ i.translations

example : Spec.pre { translations := ["en", "fr", "es"] } ∧
          Spec.post { translations := ["en", "fr", "es"] }
                    { selectedTranslation := "fr" } := by
  unfold Spec; decide
