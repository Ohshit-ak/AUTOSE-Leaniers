import ContractForge
open ContractForge

-- 14.2.13: 14.2.13 It should be possible for the system to record: (O) shunting group composition at a given instant; the source and time a shunting emergency call was transmitted; the recipients of a shunting emergency call.
-- compiles: True · rejects_bad_example: None · checked: False

structure ShuntingGroup where
  composition : List String
  deriving DecidableEq, Repr

structure EmergencyCall where
  source : String
  time   : Nat  -- time in seconds since a fixed reference point
  recipients : List String
  deriving DecidableEq, Repr

structure Input where
  shuntingGroup : ShuntingGroup
  emergencyCall : Option EmergencyCall
  deriving DecidableEq, Repr

structure Output where
  shuntingGroup : ShuntingGroup
  emergencyCall : Option EmergencyCall
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.shuntingGroup = i.shuntingGroup ∧
                     o.emergencyCall = i.emergencyCall

example : Spec.pre { shuntingGroup := { composition := ["L1", "L2"] },
                     emergencyCall := some { source := "Station", time := 120,
                                             recipients := ["Engineer1", "Engineer2"] } } ∧
          Spec.post { shuntingGroup := { composition := ["L1", "L2"] },
                      emergencyCall := some { source := "Station", time := 120,
                                              recipients := ["Engineer1", "Engineer2"] } }
                    { shuntingGroup := { composition := ["L1", "L2"] },
                      emergencyCall := some { source := "Station", time := 120,
                                              recipients := ["Engineer1", "Engineer2"] } } := by
  unfold Spec; decide
