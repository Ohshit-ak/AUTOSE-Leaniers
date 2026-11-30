import ContractForge
open ContractForge

-- 3.2.2.1/S2: The TCS shall provide the capability to control the AV flight commands as well as to release the AV to an autonomous flight control mode. [SSS118] AV telemetry data shall be available to support other TCS functions as required. [SSS119] The TCS shall provide the capability to control the flight of the selected AV in accordance with the specific AV's operational performance capabilities. [SSS120] The TCS shall provide the capability to fully control and display the AV's Identification Friend or Foe (IFF). [SSS121] The TCS shall provide the capability to enter AV preset limits which, as a minimum, will include airspeed limits, altitude limits, and fuel limits. [SSS122]

-- L0 spec

structure Input where
  airspeedLimit  : Option Nat
  altitudeLimit  : Option Nat
  fuelLimit      : Option Nat
  iFF            : Option String
  deriving DecidableEq, Repr

structure Output where
  airspeedControl : Bool
  altitudeControl : Bool
  fuelControl     : Bool
  iFFControl      : Bool
  telemetry       : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.airspeedLimit ≠ none ∨ i.altitudeLimit ≠ none ∨ i.fuelLimit ≠ none ∨ i.iFF ≠ none
  post := fun i o => (o.airspeedControl = true ↔ i.airspeedLimit ≠ none) ∧
                     (o.altitudeControl = true ↔ i.altitudeLimit ≠ none) ∧
                     (o.fuelControl = true ↔ i.fuelLimit ≠ none) ∧
                     (o.iFFControl = true ↔ i.iFF ≠ none) ∧
                     (o.telemetry = true ↔ i.iFF ≠ none)

example : Spec.pre { airspeedLimit := some 500, altitudeLimit := some 10000, fuelLimit := some 10000, iFF := some "123456" } ∧
          Spec.post { airspeedLimit := some 500, altitudeLimit := some 10000, fuelLimit := some 10000, iFF := some "123456" }
                    { airspeedControl := true, altitudeControl := true, fuelControl := true, iFFControl := true, telemetry := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { airspeedControl := decide (x.airspeedLimit ≠ none),
    altitudeControl := decide (x.altitudeLimit ≠ none),
    fuelControl := decide (x.fuelLimit ≠ none),
    iFFControl := decide (x.iFF ≠ none),
    telemetry := decide (x.iFF ≠ none) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
