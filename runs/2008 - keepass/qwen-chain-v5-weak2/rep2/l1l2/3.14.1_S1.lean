import ContractForge
open ContractForge

-- 3.14.1/S1: The user can select between a number of translations that are available at KeePass website.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selectedTranslation := x.translations.headD "" }
