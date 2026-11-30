import ContractForge
open ContractForge

-- 14.2.13: 14.2.13 It should be possible for the system to record: (O) shunting group composition at a given instant; the source and time a shunting emergency call was transmitted; the recipients of a shunting emergency call.

-- L0 spec

structure ShuntingGroup where
  wagons : List String
  deriving DecidableEq, Repr

structure EmergencyCall where
  source : String
  time   : Nat
  recipients : List String
  deriving DecidableEq, Repr

structure Input where
  shuntingGroups : List ShuntingGroup
  emergencyCalls : List EmergencyCall
  deriving DecidableEq, Repr

structure Output where
  recordedShuntingGroups : List ShuntingGroup
  recordedEmergencyCalls : List EmergencyCall
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.recordedShuntingGroups.length ≤ i.shuntingGroups.length ∧
                     o.recordedEmergencyCalls.length ≤ i.emergencyCalls.length ∧
                     o.recordedShuntingGroups.length > 0 ∧
                     o.recordedEmergencyCalls.length > 0 ∧
                     ∀ gs ∈ o.recordedShuntingGroups, gs ∈ i.shuntingGroups ∧
                     ∀ ec ∈ o.recordedEmergencyCalls, ec ∈ i.emergencyCalls

example : Spec.pre { shuntingGroups := [{ wagons := ["A1", "A2"] }],
                     emergencyCalls := [{ source := "Station", time := 10, recipients := ["Engineer1", "Engineer2"] }] } ∧
          Spec.post { shuntingGroups := [{ wagons := ["A1", "A2"] }],
                      emergencyCalls := [{ source := "Station", time := 10, recipients := ["Engineer1", "Engineer2"] }] }
                    { recordedShuntingGroups := [{ wagons := ["A1", "A2"] }], recordedEmergencyCalls := [{ source := "Station", time := 10, recipients := ["Engineer1", "Engineer2"] }] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  recordedShuntingGroups : List ShuntingGroup
  recordedEmergencyCalls : List EmergencyCall
  deriving DecidableEq, Repr

def RecordShuntingGroupsContract : Contract Input Mid where
  pre  := fun i => true
  post := fun i m => m.recordedShuntingGroups.length ≤ i.shuntingGroups.length ∧
                     ∀ gs ∈ m.recordedShuntingGroups, gs ∈ i.shuntingGroups

def RecordEmergencyCallsContract : Contract Mid Output where
  pre  := fun _ => true
  post := fun m o => o.recordedEmergencyCalls.length ≤ m.recordedShuntingGroups.length ∧
                     o.recordedEmergencyCalls.length ≤ m.recordedEmergencyCalls.length ∧
                     o.recordedShuntingGroups.length > 0 ∧
                     o.recordedEmergencyCalls.length > 0 ∧
                     ∀ ec ∈ o.recordedEmergencyCalls, ec ∈ m.recordedEmergencyCalls
