import ContractForge
open ContractForge

-- 14.2.4/S1: After the "regular shunting mode ON" procedure has been completed, the procedures shown in table 14-2 and 14-3 shall be used to register the shunting leader and shunting members to a dedicated group call.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  shuntingModeON : Bool
  shuntingLeader  : String
  shuntingMembers : List String
  deriving DecidableEq, Repr

structure Output where
  registeredLeader  : Bool
  registeredMembers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shuntingModeON = true
  post := fun i o => 
    (o.registeredLeader = true ↔ i.shuntingLeader ≠ "") ∧
    (o.registeredMembers.length = i.shuntingMembers.length ∧
     ∀ m ∈ i.shuntingMembers, o.registeredMembers.contains m = true)

example : Spec.pre { shuntingModeON := true, shuntingLeader := "John", shuntingMembers := ["Alice", "Bob"] } ∧
          Spec.post { shuntingModeON := true, shuntingLeader := "John", shuntingMembers := ["Alice", "Bob"] }
                    { registeredLeader := true, registeredMembers := ["Alice", "Bob"] } := by
  unfold Spec; decide
