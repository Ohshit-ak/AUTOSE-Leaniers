import ContractForge
open ContractForge

-- 3.2.2.1/S2: The TCS shall provide the capability to control the AV flight commands as well as to release the AV to an autonomous flight control mode. [SSS118] AV telemetry data shall be available to support other TCS functions as required. [SSS119] The TCS shall provide the capability to control the flight of the selected AV in accordance with the specific AV's operational performance capabilities. [SSS120] The TCS shall provide the capability to fully control and display the AV's Identification Friend or Foe (IFF). [SSS121] The TCS shall provide the capability to enter AV preset limits which, as a minimum, will include airspeed limits, altitude limits, and fuel limits. [SSS122]

-- L0 spec

structure Input where
  avControlMode : Bool  -- True for manual control, False for autonomous
  airspeedLimit  : Nat  -- Airspeed limit in knots
  altitudeLimit  : Nat  -- Altitude limit in feet
  fuelLimit      : Nat  -- Fuel limit in gallons
  deriving DecidableEq, Repr

structure Output where
  avControlMode : Bool  -- True for manual control, False for autonomous
  airspeed       : Nat  -- Current airspeed in knots
  altitude       : Nat  -- Current altitude in feet
  fuel           : Nat  -- Current fuel in gallons
  iFFStatus      : Bool  -- True for friend, False for foe
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    0 < i.airspeedLimit ∧ 
    0 < i.altitudeLimit ∧ 
    0 < i.fuelLimit
  post := fun i o =>
    o.avControlMode = i.avControlMode ∧
    (o.avControlMode = true → 
      (o.airspeed ≤ i.airspeedLimit) ∧ 
      (o.altitude ≤ i.altitudeLimit) ∧ 
      (o.fuel ≤ i.fuelLimit)) ∧
    (o.avControlMode = false → 
      (o.airspeed = 0) ∧ 
      (o.altitude = 0) ∧ 
      (o.fuel = 0) ∧ 
      o.iFFStatus = True)

example : Spec.pre { avControlMode := true, airspeedLimit := 250, altitudeLimit := 10000, fuelLimit := 5000 } ∧
          Spec.post { avControlMode := true, airspeedLimit := 250, altitudeLimit := 10000, fuelLimit := 5000 }
                     { avControlMode := true, airspeed := 150, altitude := 5000, fuel := 3000, iFFStatus := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { avControlMode := x.avControlMode,
    airspeed := if x.avControlMode then x.airspeedLimit else 0,
    altitude := if x.avControlMode then x.altitudeLimit else 0,
    fuel := if x.avControlMode then x.fuelLimit else 0,
    iFFStatus := if x.avControlMode then True else True }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
