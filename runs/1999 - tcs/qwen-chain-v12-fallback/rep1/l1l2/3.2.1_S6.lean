import ContractForge
open ContractForge

-- 3.2.1/S6: The TCS shall automatically check the validity of the intended mission plan prior to being uploaded including altitude constraints, payload constraints, data link range constraints, airspace restrictions, fuel limitations, threat constraints, data link terrain masking effects, and Loss of Link (LOL) Plan. [SSS073] The TCS shall notify the operator of all discrepancies found during the mission plan check as well as indicate successful completion of the mission plan check. [SSS074] The TCS shall provide the capability to override validation faults after the fault is acknowledged by the operator. [SSS540] The TCS shall allow the operator to set the LOL delay timer(s) during mission planning. [SSS075] The LOL delay is the time from when the AV detects an unplanned LOL to the time it initiates LOL procedures.

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  valid : Bool
  discrepancies : List String
  lolDelayTimer : Nat
  deriving DecidableEq, Repr

def ComputeValidityContract : Contract Input Mid where
  pre  := fun i => i.missionPlan ≠ "" ∧ 0 < i.altConstraints ∧ 0 < i.payloadConstraints ∧
                  0 < i.dataLinkRange ∧ i.airspaceRestrictions.Nodup ∧ 0 < i.fuelLimit ∧
                  i.threatConstraints.Nodup ∧ i.dataLinkTerrainMasking.Nodup ∧
                  i.lolPlan.Nodup ∧ 0 < i.lolDelayTimer
  post := fun i m => ((m.valid = true ↔
                       i.altConstraints ≤ 10000 ∧
                       i.payloadConstraints ≤ 1000 ∧
                       i.dataLinkRange ≤ 50000 ∧
                       i.airspaceRestrictions.all (fun s => s.length ≤ 100) ∧
                       i.fuelLimit ≤ 50000 ∧
                       i.threatConstraints.all (fun s => s.length ≤ 100) ∧
                       i.dataLinkTerrainMasking.all (fun s => s.length ≤ 100) ∧
                       i.lolPlan.all (fun s => s.length ≤ 100) ∧
                       i.lolDelayTimer ≤ 3600) ∧
             (m.valid = false →
              m.discrepancies.length > 0 ∧
              m.lolDelayTimer = i.lolDelayTimer)) ∧ m.lolDelayTimer = i.lolDelayTimer

def GenerateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.valid = m.valid) ∧
                     (o.discrepancies.length = if m.valid then 0 else m.discrepancies.length) ∧
                     (o.lolDelayTimer = m.lolDelayTimer) ∧
                     (o.override = false)



theorem po1 : Contract.Compatible ComputeValidityContract GenerateOutputContract := by
  discharge_po1 [ComputeValidityContract, GenerateOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeValidityContract.seq GenerateOutputContract) Spec := by
  discharge_po2 [ComputeValidityContract, GenerateOutputContract, Spec]

-- L2 ComputeValidityContract (success=True)

def ComputeValidityContractImpl (x : Input) : Mid :=
  { valid := decide (x.altConstraints ≤ 10000 ∧
                       x.payloadConstraints ≤ 1000 ∧
                       x.dataLinkRange ≤ 50000 ∧
                       x.airspaceRestrictions.all (fun s => s.length ≤ 100) ∧
                       x.fuelLimit ≤ 50000 ∧
                       x.threatConstraints.all (fun s => s.length ≤ 100) ∧
                       x.dataLinkTerrainMasking.all (fun s => s.length ≤ 100) ∧
                       x.lolPlan.all (fun s => s.length ≤ 100) ∧
                       x.lolDelayTimer ≤ 3600),
    discrepancies := if x.altConstraints > 10000 then ["AltConstraints too high"] else
                     if x.payloadConstraints > 1000 then ["PayloadConstraints too high"] else
                     if x.dataLinkRange > 50000 then ["DataLinkRange too high"] else
                     if x.airspaceRestrictions.any (fun s => s.length > 100) then ["AirspaceRestrictions too long"] else
                     if x.fuelLimit > 50000 then ["FuelLimit too high"] else
                     if x.threatConstraints.any (fun s => s.length > 100) then ["ThreatConstraints too long"] else
                     if x.dataLinkTerrainMasking.any (fun s => s.length > 100) then ["DataLinkTerrainMasking too long"] else
                     if x.lolPlan.any (fun s => s.length > 100) then ["LOLPan too long"] else
                     if x.lolDelayTimer > 3600 then ["LOLDelayTimer too high"] else [],
    lolDelayTimer := x.lolDelayTimer }

theorem ComputeValidityContractImpl_ok : ComputeValidityContract.Satisfies ComputeValidityContractImpl := by
  discharge_po3 [ComputeValidityContract, ComputeValidityContractImpl]

-- L2 GenerateOutputContract (success=True)

def GenerateOutputContractImpl (x : Mid) : Output :=
  { valid := x.valid,
    discrepancies := if x.valid then [] else x.discrepancies,
    lolDelayTimer := x.lolDelayTimer,
    override := false }

theorem GenerateOutputContractImpl_ok : GenerateOutputContract.Satisfies GenerateOutputContractImpl := by
  discharge_po3 [GenerateOutputContract, GenerateOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (GenerateOutputContractImpl ∘ ComputeValidityContractImpl) :=
  Contract.system_sound po1 po2 ComputeValidityContractImpl_ok GenerateOutputContractImpl_ok
