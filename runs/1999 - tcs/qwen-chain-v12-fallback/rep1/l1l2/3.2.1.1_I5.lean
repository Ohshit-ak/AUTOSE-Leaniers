import ContractForge
open ContractForge

-- 3.2.1.1/I5: Payload search area information such as: visual acuity range due to atmospheric conditions, diurnal transition periods for thermal imagery, and lunar and solar terrain shadowing. [SSS086]

-- L0 spec

structure Input where
  visualAcuityRange : String
  diurnalTransitionPeriod : String
  lunarShadowing : String
  solarShadowing : String
  deriving DecidableEq, Repr

structure Output where
  visualAcuityRangeInfo : String
  diurnalTransitionPeriodInfo : String
  lunarShadowingInfo : String
  solarShadowingInfo : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visualAcuityRange ≠ "" ∧
                   i.diurnalTransitionPeriod ≠ "" ∧
                   i.lunarShadowing ≠ "" ∧
                   i.solarShadowing ≠ ""
  post := fun i o => o.visualAcuityRangeInfo = i.visualAcuityRange ∧
                     o.diurnalTransitionPeriodInfo = i.diurnalTransitionPeriod ∧
                     o.lunarShadowingInfo = i.lunarShadowing ∧
                     o.solarShadowingInfo = i.solarShadowing

example : Spec.pre { visualAcuityRange := "10-20", diurnalTransitionPeriod := "6-18", lunarShadowing := "yes", solarShadowing := "no" } ∧
          Spec.post { visualAcuityRange := "10-20", diurnalTransitionPeriod := "6-18", lunarShadowing := "yes", solarShadowing := "no" }
                    { visualAcuityRangeInfo := "10-20", diurnalTransitionPeriodInfo := "6-18", lunarShadowingInfo := "yes", solarShadowingInfo := "no" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { visualAcuityRangeInfo := x.visualAcuityRange,
    diurnalTransitionPeriodInfo := x.diurnalTransitionPeriod,
    lunarShadowingInfo := x.lunarShadowing,
    solarShadowingInfo := x.solarShadowing }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
