import ContractForge
open ContractForge

-- 3.2.1.1/I5: Payload search area information such as: visual acuity range due to atmospheric conditions, diurnal transition periods for thermal imagery, and lunar and solar terrain shadowing. [SSS086]

-- L0 spec

structure Input where
  visualAcuityRange : List Nat
  diurnalTransitionPeriods : List Nat
  lunarAndSolarShadows : List Nat
  deriving DecidableEq, Repr

structure Output where
  searchAreaInfo : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visualAcuityRange.Nodup ∧ i.diurnalTransitionPeriods.Nodup ∧ i.lunarAndSolarShadows.Nodup
  post := fun i o => o.searchAreaInfo.length = 3 ∧
                     (∀ j ∈ o.searchAreaInfo, j = "Visual Acuity Range" ∨
                      j = "Diurnal Transition Periods" ∨
                      j = "Lunar and Solar Terrain Shadowing") ∧
                     (o.searchAreaInfo.contains "Visual Acuity Range" ↔ i.visualAcuityRange.length > 0) ∧
                     (o.searchAreaInfo.contains "Diurnal Transition Periods" ↔ i.diurnalTransitionPeriods.length > 0) ∧
                     (o.searchAreaInfo.contains "Lunar and Solar Terrain Shadowing" ↔ i.lunarAndSolarShadows.length > 0)

example : Spec.pre { visualAcuityRange := [1000, 2000], diurnalTransitionPeriods := [1200, 1800], lunarAndSolarShadows := [2400] } ∧
          Spec.post { visualAcuityRange := [1000, 2000], diurnalTransitionPeriods := [1200, 1800], lunarAndSolarShadows := [2400] }
                    { searchAreaInfo := ["Visual Acuity Range", "Diurnal Transition Periods", "Lunar and Solar Terrain Shadowing"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { searchAreaInfo := ["Visual Acuity Range", "Diurnal Transition Periods", "Lunar and Solar Terrain Shadowing"] }
