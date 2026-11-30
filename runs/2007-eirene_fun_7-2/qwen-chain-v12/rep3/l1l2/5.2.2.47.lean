import ContractForge
open ContractForge

-- 5.2.2.47: 5.2.2.47 An audible and visual indication of the incoming call shall be provided when a Cab radio receives a group or broadcast call. (M)

-- L0 spec

structure Input where
  radioId : Nat
  callType : String
  deriving DecidableEq, Repr

structure Output where
  audible : Bool
  visual : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType ∈ ["group", "broadcast"]
  post := fun i o => (o.audible = true ↔ i.callType = "group" ∨ i.callType = "broadcast") ∧
                     (o.visual = true ↔ i.callType = "group" ∨ i.callType = "broadcast")

example : Spec.pre { radioId := 1, callType := "group" } ∧
          Spec.post { radioId := 1, callType := "group" }
                    { audible := true, visual := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { audible := decide (x.callType = "group" ∨ x.callType = "broadcast"),
    visual := decide (x.callType = "group" ∨ x.callType = "broadcast") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
