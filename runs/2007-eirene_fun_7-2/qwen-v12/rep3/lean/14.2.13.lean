import ContractForge
open ContractForge

-- 14.2.13: 14.2.13 It should be possible for the system to record: (O) shunting group composition at a given instant; the source and time a shunting emergency call was transmitted; the recipients of a shunting emergency call.
-- compiles: True · rejects_bad_example: True · checked: True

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
