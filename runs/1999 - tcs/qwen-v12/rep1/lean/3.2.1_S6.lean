import ContractForge
open ContractForge

-- 3.2.1/S6: The TCS shall automatically check the validity of the intended mission plan prior to being uploaded including altitude constraints, payload constraints, data link range constraints, airspace restrictions, fuel limitations, threat constraints, data link terrain masking effects, and Loss of Link (LOL) Plan. [SSS073] The TCS shall notify the operator of all discrepancies found during the mission plan check as well as indicate successful completion of the mission plan check. [SSS074] The TCS shall provide the capability to override validation faults after the fault is acknowledged by the operator. [SSS540] The TCS shall allow the operator to set the LOL delay timer(s) during mission planning. [SSS075] The LOL delay is the time from when the AV detects an unplanned LOL to the time it initiates LOL procedures.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  missionPlan : String
  altConstraints : Nat
  payloadConstraints : Nat
  dataLinkRange : Nat
  airspaceRestrictions : List String
  fuelLimit : Nat
  threatConstraints : List String
  dataLinkTerrainMasking : List String
  lolPlan : List String
  lolDelayTimer : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  discrepancies : List String
  lolDelayTimer : Nat
  override : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.missionPlan ≠ "" ∧ 0 < i.altConstraints ∧ 0 < i.payloadConstraints ∧
                  0 < i.dataLinkRange ∧ i.airspaceRestrictions.Nodup ∧ 0 < i.fuelLimit ∧
                  i.threatConstraints.Nodup ∧ i.dataLinkTerrainMasking.Nodup ∧
                  i.lolPlan.Nodup ∧ 0 < i.lolDelayTimer
  post := fun i o => (o.valid = true ↔
                       i.altConstraints ≤ 10000 ∧
                       i.payloadConstraints ≤ 1000 ∧
                       i.dataLinkRange ≤ 50000 ∧
                       i.airspaceRestrictions.all (fun s => s.length ≤ 100) ∧
                       i.fuelLimit ≤ 50000 ∧
                       i.threatConstraints.all (fun s => s.length ≤ 100) ∧
                       i.dataLinkTerrainMasking.all (fun s => s.length ≤ 100) ∧
                       i.lolPlan.all (fun s => s.length ≤ 100) ∧
                       i.lolDelayTimer ≤ 3600) ∧
             (o.valid = false →
              o.discrepancies.length > 0 ∧
              o.lolDelayTimer = i.lolDelayTimer ∧
              o.override = false) ∧
             (o.valid = true →
              o.lolDelayTimer = i.lolDelayTimer ∧
              o.override = false)

example : Spec.pre { missionPlan := "mission1", altConstraints := 5000, payloadConstraints := 1000, dataLinkRange := 20000, airspaceRestrictions := ["area1", "area2"], fuelLimit := 20000, threatConstraints := ["threat1", "threat2"], dataLinkTerrainMasking := ["mask1", "mask2"], lolPlan := ["plan1", "plan2"], lolDelayTimer := 300 } ∧
          Spec.post { missionPlan := "mission1", altConstraints := 5000, payloadConstraints := 1000, dataLinkRange := 20000, airspaceRestrictions := ["area1", "area2"], fuelLimit := 20000, threatConstraints := ["threat1", "threat2"], dataLinkTerrainMasking := ["mask1", "mask2"], lolPlan := ["plan1", "plan2"], lolDelayTimer := 300 }
                    { valid := true, discrepancies := [], lolDelayTimer := 300, override := false } := by
  unfold Spec; decide
