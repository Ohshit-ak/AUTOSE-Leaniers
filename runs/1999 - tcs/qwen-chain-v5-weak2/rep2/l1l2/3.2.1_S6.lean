import ContractForge
open ContractForge

-- 3.2.1/S6: The TCS shall automatically check the validity of the intended mission plan prior to being uploaded including altitude constraints, payload constraints, data link range constraints, airspace restrictions, fuel limitations, threat constraints, data link terrain masking effects, and Loss of Link (LOL) Plan. [SSS073] The TCS shall notify the operator of all discrepancies found during the mission plan check as well as indicate successful completion of the mission plan check. [SSS074] The TCS shall provide the capability to override validation faults after the fault is acknowledged by the operator. [SSS540] The TCS shall allow the operator to set the LOL delay timer(s) during mission planning. [SSS075] The LOL delay is the time from when the AV detects an unplanned LOL to the time it initiates LOL procedures.

-- L0 spec

structure Input where
  missionPlan : String
  altitudeConstraints : List Nat
  payloadConstraints : List Nat
  dataLinkRangeConstraints : List Nat
  airspaceRestrictions : List String
  fuelLimitations : List Nat
  threatConstraints : List String
  dataLinkTerrainMasking : List String
  lolPlan : List Nat
  lolDelayTimer : Option Nat
  deriving DecidableEq, Repr

structure Output where
  discrepancies : List String
  valid : Bool
  override : Bool
  lolDelayTimer : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.missionPlan ≠ "" ∧
                   i.altitudeConstraints.Nodup ∧
                   i.payloadConstraints.Nodup ∧
                   i.dataLinkRangeConstraints.Nodup ∧
                   i.airspaceRestrictions.Nodup ∧
                   i.fuelLimitations.Nodup ∧
                   i.threatConstraints.Nodup ∧
                   i.dataLinkTerrainMasking.Nodup ∧
                   i.lolPlan.Nodup
  post := fun i o => (o.valid = true ↔
    i.altitudeConstraints.all (fun alt => 0 < alt) ∧
    i.payloadConstraints.all (fun payload => 0 < payload) ∧
    i.dataLinkRangeConstraints.all (fun range => 0 < range) ∧
    i.airspaceRestrictions.all (fun s => s ≠ "") ∧
    i.fuelLimitations.all (fun fuel => 0 < fuel) ∧
    i.threatConstraints.all (fun t => t ≠ "") ∧
    i.dataLinkTerrainMasking.all (fun t => t ≠ "") ∧
    i.lolPlan.all (fun t => 0 < t)) ∧
    (o.discrepancies.length = 0 ↔ o.valid = true) ∧
    (o.override = true ↔ o.valid = false) ∧
    (o.lolDelayTimer = i.lolDelayTimer)

example : Spec.pre { missionPlan := "Test Plan", altitudeConstraints := [100, 200, 300], payloadConstraints := [5, 10, 15], dataLinkRangeConstraints := [500, 600, 700], airspaceRestrictions := ["Area A", "Area B"], fuelLimitations := [1000, 2000, 3000], threatConstraints := ["Threat A", "Threat B"], dataLinkTerrainMasking := ["Mask A", "Mask B"], lolPlan := [10, 20, 30], lolDelayTimer := none } ∧ Spec.post { missionPlan := "Test Plan", altitudeConstraints := [100, 200, 300], payloadConstraints := [5, 10, 15], dataLinkRangeConstraints := [500, 600, 700], airspaceRestrictions := ["Area A", "Area B"], fuelLimitations := [1000, 2000, 3000], threatConstraints := ["Threat A", "Threat B"], dataLinkTerrainMasking := ["Mask A", "Mask B"], lolPlan := [10, 20, 30], lolDelayTimer := none } { discrepancies := [], valid := true, override := false, lolDelayTimer := none } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { discrepancies := if x.altitudeConstraints.all (fun alt => 0 < alt) ∧
                         x.payloadConstraints.all (fun payload => 0 < payload) ∧
                         x.dataLinkRangeConstraints.all (fun range => 0 < range) ∧
                         x.airspaceRestrictions.all (fun s => s ≠ "") ∧
                         x.fuelLimitations.all (fun fuel => 0 < fuel) ∧
                         x.threatConstraints.all (fun t => t ≠ "") ∧
                         x.dataLinkTerrainMasking.all (fun t => t ≠ "") ∧
                         x.lolPlan.all (fun t => 0 < t) then [] else
                         List.map (fun alt => s!"Altitude constraint {alt} is non-positive") x.altitudeConstraints ++
                         List.map (fun payload => s!"Payload constraint {payload} is non-positive") x.payloadConstraints ++
                         List.map (fun range => s!"Data link range constraint {range} is non-positive") x.dataLinkRangeConstraints ++
                         List.map (fun s => s!"Airspace restriction {s} is empty") x.airspaceRestrictions ++
                         List.map (fun fuel => s!"Fuel limitation {fuel} is non-positive") x.fuelLimitations ++
                         List.map (fun t => s!"Threat constraint {t} is empty") x.threatConstraints ++
                         List.map (fun t => s!"Data link terrain masking {t} is empty") x.dataLinkTerrainMasking ++
                         List.map (fun t => s!"LOL plan constraint {t} is non-positive") x.lolPlan,
    valid := decide (x.altitudeConstraints.all (fun alt => 0 < alt) ∧
    x.payloadConstraints.all (fun payload => 0 < payload) ∧
    x.dataLinkRangeConstraints.all (fun range => 0 < range) ∧
    x.airspaceRestrictions.all (fun s => s ≠ "") ∧
    x.fuelLimitations.all (fun fuel => 0 < fuel) ∧
    x.threatConstraints.all (fun t => t ≠ "") ∧
    x.dataLinkTerrainMasking.all (fun t => t ≠ "") ∧
    x.lolPlan.all (fun t => 0 < t)),
    override := if x.altitudeConstraints.all (fun alt => 0 < alt) ∧
                x.payloadConstraints.all (fun payload => 0 < payload) ∧
                x.dataLinkRangeConstraints.all (fun range => 0 < range) ∧
                x.airspaceRestrictions.all (fun s => s ≠ "") ∧
                x.fuelLimitations.all (fun fuel => 0 < fuel) ∧
                x.threatConstraints.all (fun t => t ≠ "") ∧
                x.dataLinkTerrainMasking.all (fun t => t ≠ "") ∧
                x.lolPlan.all (fun t => 0 < t) then false else true,
    lolDelayTimer := x.lolDelayTimer }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
