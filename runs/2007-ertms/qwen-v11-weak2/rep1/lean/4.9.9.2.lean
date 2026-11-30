import ContractForge
open ContractForge

-- 4.9.9.2: The following train data shall be sent from the on board to the trackside: Train running number STM ready for use train gauge Max. axle load status of air tight system type of el. power accepted international train category max. train speed train length
-- compiles: True · rejects_bad_example: True · checked: True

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
