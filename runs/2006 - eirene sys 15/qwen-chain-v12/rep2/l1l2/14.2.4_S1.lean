import ContractForge
open ContractForge

-- 14.2.4/S1: After the "regular shunting mode ON" procedure has been completed, the procedures shown in table 14-2 and 14-3 shall be used to register the shunting leader and shunting members to a dedicated group call.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { leaderRegistered := true,
    membersRegistered := x.shuntingMembers,
    groupCallEnabled := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
