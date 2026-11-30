import ContractForge
open ContractForge

-- 7.2.2.23: 7.2.2.23 Reception of this call shall proceed as for a standard group or broadcast call except that a distinctive audible and visual indication shall be provided. (M) Terminate calls

-- L0 spec

structure Call where
  type : String
  duration : Nat
  deriving DecidableEq, Repr

structure Input where
  callType : String
  duration : Nat
  isOperationalRadio : Bool
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  indication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isOperationalRadio = true
  post := fun i o => (o.terminated = true ↔ i.callType = "standard group" ∨ i.callType = "broadcast") ∧
                     (o.indication = true ↔ i.callType = "standard group" ∨ i.callType = "broadcast")

example : Spec.pre { callType := "standard group", duration := 5, isOperationalRadio := true } ∧
          Spec.post { callType := "standard group", duration := 5, isOperationalRadio := true }
                    { terminated := true, indication := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { terminated := decide (x.callType = "standard group" ∨ x.callType = "broadcast"),
    indication := decide (x.callType = "standard group" ∨ x.callType = "broadcast") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
