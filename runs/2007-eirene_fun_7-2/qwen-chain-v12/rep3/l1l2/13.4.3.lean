import ContractForge
open ContractForge

-- 13.4.3: 13.4.3 The confirmation message shall commence at the end of the call or if the radio moves out of the call area. (M)

-- L0 spec

structure Call where
  ended : Bool
  deriving DecidableEq, Repr

structure Input where
  radioInCallArea : Bool
  call           : Call
  deriving DecidableEq, Repr

structure Output where
  confirmationMessage : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call.ended = true ∨ i.radioInCallArea = false
  post := fun i o => o.confirmationMessage ≠ "" ∧
                     (o.confirmationMessage = "Confirmation message at the end of the call" ↔ i.call.ended = true) ∧
                     (o.confirmationMessage = "Confirmation message when radio moves out of call area" ↔ i.call.ended = false ∧ i.radioInCallArea = false)

example : Spec.pre { radioInCallArea := false, call := { ended := true } } ∧ Spec.post { radioInCallArea := false, call := { ended := true } } { confirmationMessage := "Confirmation message at the end of the call" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmationMessage := if x.call.ended = true then "Confirmation message at the end of the call" else if x.call.ended = false ∧ x.radioInCallArea = false then "Confirmation message when radio moves out of call area" else "Invalid input" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
