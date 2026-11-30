import ContractForge
open ContractForge

-- 3.14.1/S1: The user can select between a number of translations that are available at KeePass website.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { selectedLanguage := x.selectedLanguage,
    availableLanguages := x.availableLanguages }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
