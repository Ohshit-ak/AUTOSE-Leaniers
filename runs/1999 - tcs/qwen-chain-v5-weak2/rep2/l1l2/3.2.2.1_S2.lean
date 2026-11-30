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
      o.iFFStatus = true)

example : Spec.pre { avControlMode := true, airspeedLimit := 250, altitudeLimit := 10000, fuelLimit := 5000 } ∧
          Spec.post { avControlMode := true, airspeedLimit := 250, altitudeLimit := 10000, fuelLimit := 5000 }
                     { avControlMode := true, airspeed := 150, altitude := 5000, fuel := 3000, iFFStatus := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  avControlMode : Bool
  airspeed      : Nat
  altitude      : Nat
  fuel          : Nat
  deriving DecidableEq, Repr

def ComputeFieldsContract : Contract Input Mid where
  pre  := fun i => 
    0 < i.airspeedLimit ∧ 
    0 < i.altitudeLimit ∧ 
    0 < i.fuelLimit
  post := fun i m => 
    m.avControlMode = i.avControlMode ∧
    (m.avControlMode = true → 
      (m.airspeed ≤ i.airspeedLimit) ∧ 
      (m.altitude ≤ i.altitudeLimit) ∧ 
      (m.fuel ≤ i.fuelLimit))

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => 
    o.avControlMode = m.avControlMode ∧
    (o.avControlMode = true → 
      (o.airspeed = m.airspeed) ∧ 
      (o.altitude = m.altitude) ∧ 
      (o.fuel = m.fuel) ∧ 
      (o.iFFStatus = true)) ∧
    (o.avControlMode = false → 
      (o.airspeed = 0) ∧ 
      (o.altitude = 0) ∧ 
      (o.fuel = 0) ∧ 
      o.iFFStatus = true)

theorem po1 : Contract.Compatible ComputeFieldsContract FinalizeOutputContract := by
  discharge_po1 [ComputeFieldsContract, FinalizeOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeFieldsContract.seq FinalizeOutputContract) Spec := by
  discharge_po2 [ComputeFieldsContract, FinalizeOutputContract, Spec]

-- L2 ComputeFieldsContract (success=True)

def ComputeFieldsContractImpl (x : Input) : Mid :=
  { avControlMode := x.avControlMode,
    airspeed := min x.airspeedLimit x.airspeedLimit,
    altitude := min x.altitudeLimit x.altitudeLimit,
    fuel := min x.fuelLimit x.fuelLimit }

theorem ComputeFieldsContractImpl_ok : ComputeFieldsContract.Satisfies ComputeFieldsContractImpl := by
  discharge_po3 [ComputeFieldsContract, ComputeFieldsContractImpl]

-- L2 FinalizeOutputContract (success=True)

def FinalizeOutputContractImpl (x : Mid) : Output :=
  { avControlMode := x.avControlMode,
    airspeed := if x.avControlMode then x.airspeed else 0,
    altitude := if x.avControlMode then x.altitude else 0,
    fuel := if x.avControlMode then x.fuel else 0,
    iFFStatus := if x.avControlMode then true else true }

theorem FinalizeOutputContractImpl_ok : FinalizeOutputContract.Satisfies FinalizeOutputContractImpl := by
  discharge_po3 [FinalizeOutputContract, FinalizeOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FinalizeOutputContractImpl ∘ ComputeFieldsContractImpl) :=
  Contract.system_sound po1 po2 ComputeFieldsContractImpl_ok FinalizeOutputContractImpl_ok
