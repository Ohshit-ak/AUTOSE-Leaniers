import ContractForge
open ContractForge

-- 14.2.12: 14.2.12 It shall be possible for all shunting drivers and shunting group members to receive a shunting emergency call from any equipment capable of taking part in shunting communications. The shunting emergency call shall cause the audible link assurance signal to be interrupted. (M)

-- L0 spec

structure Input where
  shuntingDriver : Bool
  shuntingGroupMember : Bool
  equipment : Bool
  interruptSignal : Bool
  deriving DecidableEq, Repr

structure Output where
  interruptSignal : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shuntingDriver ∨ i.shuntingGroupMember ∨ i.equipment
  post := fun i o => (o.interruptSignal = true ↔ i.interruptSignal = false)

example : Spec.pre { shuntingDriver := true, shuntingGroupMember := false, equipment := false, interruptSignal := false } ∧
          Spec.post { shuntingDriver := true, shuntingGroupMember := false, equipment := false, interruptSignal := false }
                    { interruptSignal := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { interruptSignal := decide (x.interruptSignal = false) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
