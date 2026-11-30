import ContractForge
open ContractForge

-- 4.3.6.6: The driver shall have the possibility to select the language, this does not concern non pre-defined texts sent from the trackside.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { indicationDisplayed := x.selectedLanguage }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
