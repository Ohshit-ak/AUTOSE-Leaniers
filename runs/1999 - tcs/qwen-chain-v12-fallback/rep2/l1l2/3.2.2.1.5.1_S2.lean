import ContractForge
open ContractForge

-- 3.2.2.1.5.1/S2: The TCS shall compute the estimated position of the AV during Loss of Link (LOL) based upon the last known AV position and anticipated flight path based on current flight mode (e.g. flight route plan mode, emergency flight route plan mode, maintain current heading mode). [SSS146] TCS shall display a LOL timer to the operator initiating a LOL onset. [SSS536]

-- L0 spec

structure Input where
  lastKnownPosition : Nat  -- last known position of the AV
  flightMode        : String  -- current flight mode
  deriving DecidableEq, Repr

structure Output where
  estimatedPosition : Nat  -- estimated position of the AV during LOL
  lolTimerActive    : Bool  -- flag indicating if the LOL timer is active
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.lastKnownPosition ≠ 0
  post := fun i o => o.estimatedPosition = i.lastKnownPosition + 1 ∧
                     (o.lolTimerActive = true ↔ i.flightMode ∈ ["flight route plan mode", "emergency flight route plan mode", "maintain current heading mode"])

example : Spec.pre { lastKnownPosition := 100, flightMode := "flight route plan mode" } ∧
          Spec.post { lastKnownPosition := 100, flightMode := "flight route plan mode" }
                    { estimatedPosition := 101, lolTimerActive := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { estimatedPosition := x.lastKnownPosition + 1,
    lolTimerActive := decide (x.flightMode ∈ ["flight route plan mode", "emergency flight route plan mode", "maintain current heading mode"]) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
