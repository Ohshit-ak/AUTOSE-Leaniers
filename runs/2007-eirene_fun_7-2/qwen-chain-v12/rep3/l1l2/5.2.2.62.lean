import ContractForge
open ContractForge

-- 5.2.2.62: 5.2.2.62 The Cab radio system shall be able to receive incoming text messages (see section 12 for details). (M) Enter/leave shunting mode

-- L0 spec

structure Input where
  shuntingMode : Bool
  message      : String
  deriving DecidableEq, Repr

structure Output where
  shuntingMode : Bool
  message      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.shuntingMode = i.shuntingMode ∧
                     (o.message = i.message ↔ i.shuntingMode = true)

example : Spec.pre { shuntingMode := true, message := "Shunting mode activated" } ∧
          Spec.post { shuntingMode := true, message := "Shunting mode activated" }
                    { shuntingMode := true, message := "Shunting mode activated" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { shuntingMode := x.shuntingMode,
    message := if x.shuntingMode = true then x.message else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
