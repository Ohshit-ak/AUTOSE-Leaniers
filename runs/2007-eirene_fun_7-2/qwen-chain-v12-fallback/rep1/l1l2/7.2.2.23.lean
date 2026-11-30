import ContractForge
open ContractForge

-- 7.2.2.23: 7.2.2.23 Reception of this call shall proceed as for a standard group or broadcast call except that a distinctive audible and visual indication shall be provided. (M) Terminate calls

-- L0 spec

structure Input where
  callType : String
  callState : String
  deriving DecidableEq, Repr

structure Output where
  callType : String
  callState : String
  terminated : Bool
  visualIndication : Bool
  audibleIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType = "operational radio" ∧ i.callState = "reception"
  post := fun i o =>
    o.callType = i.callType ∧
    o.callState = i.callState ∧
    o.terminated = true ∧
    o.visualIndication = true ∧
    o.audibleIndication = true

example : Spec.pre { callType := "operational radio", callState := "reception" } ∧
          Spec.post { callType := "operational radio", callState := "reception" }
                    { callType := "operational radio", callState := "reception", terminated := true,
                      visualIndication := true, audibleIndication := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callType := x.callType,
    callState := x.callState,
    terminated := true,
    visualIndication := true,
    audibleIndication := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
