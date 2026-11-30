import ContractForge
open ContractForge

-- 3.2.2.1.5.1/S2: The TCS shall compute the estimated position of the AV during Loss of Link (LOL) based upon the last known AV position and anticipated flight path based on current flight mode (e.g. flight route plan mode, emergency flight route plan mode, maintain current heading mode). [SSS146] TCS shall display a LOL timer to the operator initiating a LOL onset. [SSS536]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  lastKnownPosition : Nat -- last known position of the AV
  flightMode        : String -- current flight mode
  deriving DecidableEq, Repr

structure Output where
  estimatedPosition : Nat -- estimated position of the AV during LOL
  lolTimerActive    : Bool -- whether the LOL timer is active
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.lastKnownPosition ≠ 0
  post := fun i o => o.estimatedPosition = i.lastKnownPosition + (match i.flightMode with
    | "flight route plan mode" => 10
    | "emergency flight route plan mode" => 5
    | "maintain current heading mode" => 2
    | _ => 0) ∧
    o.lolTimerActive = true

example : Spec.pre { lastKnownPosition := 100, flightMode := "flight route plan mode" } ∧
          Spec.post { lastKnownPosition := 100, flightMode := "flight route plan mode" }
                    { estimatedPosition := 110, lolTimerActive := true } := by
  unfold Spec; decide
