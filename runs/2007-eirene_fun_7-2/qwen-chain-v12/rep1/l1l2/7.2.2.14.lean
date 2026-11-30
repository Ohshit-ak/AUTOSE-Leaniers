import ContractForge
open ContractForge

-- 7.2.2.14: 7.2.2.14 Where available, the functional identity of the calling party shall be displayed. (M) Receive incoming group or broadcast voice call

-- L0 spec

structure Input where
  callerIdentity : String
  callingParty   : Option String
  deriving DecidableEq, Repr

structure Output where
  callerIdentity : String
  callerName     : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callingParty ≠ none
  post := fun i o => o.callerName = i.callingParty.getD i.callerIdentity

example : Spec.pre { callerIdentity := "John Doe", callingParty := some "Alice" } ∧
          Spec.post { callerIdentity := "John Doe", callingParty := some "Alice" }
                    { callerIdentity := "John Doe", callerName := some "Alice" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callerIdentity := x.callerIdentity,
    callerName := x.callingParty.getD x.callerIdentity }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
