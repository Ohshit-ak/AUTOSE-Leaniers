import ContractForge
open ContractForge

-- 14.2.4/S1: After the "regular shunting mode ON" procedure has been completed, the procedures shown in table 14-2 and 14-3 shall be used to register the shunting leader and shunting members to a dedicated group call.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registeredLeader := decide (x.shuntingLeader ≠ ""),
    registeredMembers := x.shuntingMembers }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
