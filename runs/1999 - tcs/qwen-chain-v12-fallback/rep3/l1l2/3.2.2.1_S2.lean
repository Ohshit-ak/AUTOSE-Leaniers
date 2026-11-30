import ContractForge
open ContractForge

-- 3.2.2.1/S2: The TCS shall provide the capability to control the AV flight commands as well as to release the AV to an autonomous flight control mode. [SSS118] AV telemetry data shall be available to support other TCS functions as required. [SSS119] The TCS shall provide the capability to control the flight of the selected AV in accordance with the specific AV's operational performance capabilities. [SSS120] The TCS shall provide the capability to fully control and display the AV's Identification Friend or Foe (IFF). [SSS121] The TCS shall provide the capability to enter AV preset limits which, as a minimum, will include airspeed limits, altitude limits, and fuel limits. [SSS122]

-- L0 spec

structure Input where
  airspeedLimit  : Nat
  altitudeLimit  : Nat
  fuelLimit      : Nat
  iFFControl     : Bool
  deriving DecidableEq, Repr

structure Output where
  airspeedControl : Bool
  altitudeControl : Bool
  fuelControl     : Bool
  iFFDisplay      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.airspeedLimit < 20000 ∧ i.altitudeLimit < 20000 ∧ i.fuelLimit < 10000
  post := fun i o => (o.airspeedControl = true ↔ i.airspeedLimit ≠ 0) ∧
                     (o.altitudeControl = true ↔ i.altitudeLimit ≠ 0) ∧
                     (o.fuelControl = true ↔ i.fuelLimit ≠ 0) ∧
                     (o.iFFDisplay = true ↔ i.iFFControl = true)

example : Spec.pre { airspeedLimit := 200, altitudeLimit := 10000, fuelLimit := 5000, iFFControl := true } ∧
          Spec.post { airspeedLimit := 200, altitudeLimit := 10000, fuelLimit := 5000, iFFControl := true }
                    { airspeedControl := true, altitudeControl := true, fuelControl := true, iFFDisplay := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { airspeedControl := decide (x.airspeedLimit ≠ 0),
    altitudeControl := decide (x.altitudeLimit ≠ 0),
    fuelControl := decide (x.fuelLimit ≠ 0),
    iFFDisplay := decide (x.iFFControl = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
