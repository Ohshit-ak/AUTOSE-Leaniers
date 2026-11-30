import ContractForge
open ContractForge

-- 5.2.3.13: 5.2.3.13 By default, prompts and information shall be displayed in the language selected by the train owner (as stored within the system). (M)

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { displayedLanguage := x.trainOwnerLanguage,
    displayedInfo := x.promptInfo }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
