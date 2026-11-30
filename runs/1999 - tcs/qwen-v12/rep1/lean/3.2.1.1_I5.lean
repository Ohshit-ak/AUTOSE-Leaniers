import ContractForge
open ContractForge

-- 3.2.1.1/I5: Payload search area information such as: visual acuity range due to atmospheric conditions, diurnal transition periods for thermal imagery, and lunar and solar terrain shadowing. [SSS086]
-- compiles: True · rejects_bad_example: True · checked: True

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
