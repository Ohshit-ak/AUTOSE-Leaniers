import ContractForge
open ContractForge

-- 14.2.4/S1: After the "regular shunting mode ON" procedure has been completed, the procedures shown in table 14-2 and 14-3 shall be used to register the shunting leader and shunting members to a dedicated group call.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  shuntingModeOn : Bool
  shuntingLeader  : String
  shuntingMembers : List String
  deriving DecidableEq, Repr

structure Output where
  leaderRegistered  : Bool
  membersRegistered : List String
  groupCallEnabled  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shuntingModeOn = true
  post := fun i o => 
    o.leaderRegistered = true ∧
    o.membersRegistered.length = i.shuntingMembers.length ∧
    (o.membersRegistered = i.shuntingMembers) ∧
    o.groupCallEnabled = true

example : Spec.pre { shuntingModeOn := true, shuntingLeader := "Alice", shuntingMembers := ["Bob", "Charlie"] } ∧
          Spec.post { shuntingModeOn := true, shuntingLeader := "Alice", shuntingMembers := ["Bob", "Charlie"] }
                    { leaderRegistered := true, membersRegistered := ["Bob", "Charlie"], groupCallEnabled := true } := by
  unfold Spec; decide
