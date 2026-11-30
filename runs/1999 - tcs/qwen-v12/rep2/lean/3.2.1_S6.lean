import ContractForge
open ContractForge

-- 3.2.1/S6: The TCS shall automatically check the validity of the intended mission plan prior to being uploaded including altitude constraints, payload constraints, data link range constraints, airspace restrictions, fuel limitations, threat constraints, data link terrain masking effects, and Loss of Link (LOL) Plan. [SSS073] The TCS shall notify the operator of all discrepancies found during the mission plan check as well as indicate successful completion of the mission plan check. [SSS074] The TCS shall provide the capability to override validation faults after the fault is acknowledged by the operator. [SSS540] The TCS shall allow the operator to set the LOL delay timer(s) during mission planning. [SSS075] The LOL delay is the time from when the AV detects an unplanned LOL to the time it initiates LOL procedures.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  missionPlan : String
  altitudeConstraints : List Nat
  payloadConstraints : List Nat
  dataLinkRangeConstraints : List Nat
  airspaceRestrictions : List String
  fuelLimit : Nat
  threatConstraints : List Nat
  dataLinkTerrainMasking : List Nat
  lolDelay : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  discrepancies : List String
  lolDelaySet : Bool
  overriding : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.missionPlan ≠ ""
  post := fun i o => (o.valid = true ↔
    (i.altitudeConstraints.Nodup ∧
     i.payloadConstraints.Nodup ∧
     i.dataLinkRangeConstraints.Nodup ∧
     i.airspaceRestrictions.Nodup ∧
     i.fuelLimit > 0 ∧
     i.threatConstraints.Nodup ∧
     i.dataLinkTerrainMasking.Nodup ∧
     i.lolDelay > 0)) ∧
    (o.discrepancies.length = 0 ↔
     i.altitudeConstraints.Nodup ∧
     i.payloadConstraints.Nodup ∧
     i.dataLinkRangeConstraints.Nodup ∧
     i.airspaceRestrictions.Nodup ∧
     i.fuelLimit > 0 ∧
     i.threatConstraints.Nodup ∧
     i.dataLinkTerrainMasking.Nodup ∧
     i.lolDelay > 0) ∧
    o.lolDelaySet = (i.lolDelay > 0) ∧
    o.overriding = (o.valid = true ∧ o.discrepancies.length = 0)

example : Spec.pre { missionPlan := "mission1",
                     altitudeConstraints := [1000, 2000],
                     payloadConstraints := [100, 200],
                     dataLinkRangeConstraints := [10000, 20000],
                     airspaceRestrictions := ["area1", "area2"],
                     fuelLimit := 10000,
                     threatConstraints := [10, 20],
                     dataLinkTerrainMasking := [300, 400],
                     lolDelay := 60 } ∧
          Spec.post { missionPlan := "mission1",
                      altitudeConstraints := [1000, 2000],
                      payloadConstraints := [100, 200],
                      dataLinkRangeConstraints := [10000, 20000],
                      airspaceRestrictions := ["area1", "area2"],
                      fuelLimit := 10000,
                      threatConstraints := [10, 20],
                      dataLinkTerrainMasking := [300, 400],
                      lolDelay := 60 }
                    { valid := true, discrepancies := [], lolDelaySet := true, overriding := true } := by
  unfold Spec; decide
