import ContractForge
open ContractForge

-- 3.2.1/S6: The TCS shall automatically check the validity of the intended mission plan prior to being uploaded including altitude constraints, payload constraints, data link range constraints, airspace restrictions, fuel limitations, threat constraints, data link terrain masking effects, and Loss of Link (LOL) Plan. [SSS073] The TCS shall notify the operator of all discrepancies found during the mission plan check as well as indicate successful completion of the mission plan check. [SSS074] The TCS shall provide the capability to override validation faults after the fault is acknowledged by the operator. [SSS540] The TCS shall allow the operator to set the LOL delay timer(s) during mission planning. [SSS075] The LOL delay is the time from when the AV detects an unplanned LOL to the time it initiates LOL procedures.
-- compiles: True · rejects_bad_example: False · checked: False

structure Input where
  missionPlan : String
  altitudeConstraints : List Nat
  payloadConstraints : List Nat
  dataLinkRangeConstraints : List Nat
  airspaceRestrictions : List String
  fuelLimitations : List Nat
  threatConstraints : List Nat
  dataLinkTerrainMasking : List String
  lolPlan : List Nat
  lolDelayTimer : Option Nat
  deriving DecidableEq, Repr

structure Output where
  discrepancies : List String
  valid : Bool
  lolDelayTimer : Nat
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
    i.altitudeConstraints.all (fun c => c > 0) ∧
    i.payloadConstraints.all (fun c => c > 0) ∧
    i.dataLinkRangeConstraints.all (fun c => c > 0) ∧
    i.airspaceRestrictions.all (fun r => r ≠ "") ∧
    i.fuelLimitations.all (fun f => f > 0) ∧
    i.threatConstraints.all (fun t => t > 0) ∧
    i.dataLinkTerrainMasking.all (fun m => m ≠ "") ∧
    i.lolPlan.all (fun p => p > 0) ∧
    o.discrepancies.length = 0) ∧
    (o.valid = false →
    o.discrepancies.length > 0 ∧
    o.lolDelayTimer = i.lolDelayTimer.getD 0)

example : Spec.pre { missionPlan := "mission1", altitudeConstraints := [1000, 2000],
                     payloadConstraints := [50, 100], dataLinkRangeConstraints := [5, 10],
                     airspaceRestrictions := ["restricted1", "restricted2"],
                     fuelLimitations := [1000, 2000], threatConstraints := [1, 2],
                     dataLinkTerrainMasking := ["mask1", "mask2"], lolPlan := [10, 20],
                     lolDelayTimer := some 30 } ∧
          Spec.post { missionPlan := "mission1", altitudeConstraints := [1000, 2000],
                      payloadConstraints := [50, 100], dataLinkRangeConstraints := [5, 10],
                      airspaceRestrictions := ["restricted1", "restricted2"],
                      fuelLimitations := [1000, 2000], threatConstraints := [1, 2],
                      dataLinkTerrainMasking := ["mask1", "mask2"], lolPlan := [10, 20],
                      lolDelayTimer := some 30 }
                    { discrepancies := [], valid := true, lolDelayTimer := 30 } := by
  unfold Spec; decide
