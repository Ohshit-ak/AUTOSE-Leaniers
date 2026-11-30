import ContractForge
open ContractForge

-- 4.9.9.2: The following train data shall be sent from the on board to the trackside: Train running number STM ready for use train gauge Max. axle load status of air tight system type of el. power accepted international train category max. train speed train length

-- L0 spec

structure TrainData where
  runningNumber : String
  gauge         : Nat
  maxAxleLoad   : Nat
  airTightSystem : Bool
  elPowerType   : String
  internationalCategory : String
  maxSpeed      : Nat
  length        : Nat
  deriving DecidableEq, Repr

structure Input where
  runningNumber : String
  gauge         : Nat
  maxAxleLoad   : Nat
  airTightSystem : Bool
  elPowerType   : String
  internationalCategory : String
  maxSpeed      : Nat
  length        : Nat
  deriving DecidableEq, Repr

structure Output where
  runningNumber : String
  gauge         : Nat
  maxAxleLoad   : Nat
  airTightSystem : Bool
  elPowerType   : String
  internationalCategory : String
  maxSpeed      : Nat
  length        : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningNumber ≠ "" ∧
                   i.gauge ≤ 1600 ∧
                   i.maxAxleLoad ≤ 250 ∧
                   i.maxSpeed > 0 ∧
                   i.length > 0
  post := fun i o => o.runningNumber = i.runningNumber ∧
                     o.gauge = i.gauge ∧
                     o.maxAxleLoad = i.maxAxleLoad ∧
                     o.airTightSystem = i.airTightSystem ∧
                     o.elPowerType = i.elPowerType ∧
                     o.internationalCategory = i.internationalCategory ∧
                     o.maxSpeed = i.maxSpeed ∧
                     o.length = i.length ∧
                     o.runningNumber ≠ "" ∧
                     o.gauge ≤ 1600 ∧
                     o.maxAxleLoad ≤ 250 ∧
                     o.maxSpeed > 0 ∧
                     o.length > 0

example : Spec.pre { runningNumber := "1234", gauge := 1435, maxAxleLoad := 25, airTightSystem := true,
                     elPowerType := "AC", internationalCategory := "IC", maxSpeed := 200, length := 200 } ∧
          Spec.post { runningNumber := "1234", gauge := 1435, maxAxleLoad := 25, airTightSystem := true,
                      elPowerType := "AC", internationalCategory := "IC", maxSpeed := 200, length := 200 }
                    { runningNumber := "1234", gauge := 1435, maxAxleLoad := 25, airTightSystem := true,
                      elPowerType := "AC", internationalCategory := "IC", maxSpeed := 200, length := 200 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { runningNumber := x.runningNumber,
    gauge := x.gauge,
    maxAxleLoad := x.maxAxleLoad,
    airTightSystem := x.airTightSystem,
    elPowerType := x.elPowerType,
    internationalCategory := x.internationalCategory,
    maxSpeed := x.maxSpeed,
    length := x.length }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
