import ContractForge
open ContractForge

-- 5.4.7/S1: Upon activation of the registration function, a USSD message (see section 11) shall be sent by the Cab radio.

-- L0 spec

structure Input where
  registrationActivated : Bool
  ussdMessageSent       : Bool
  deriving DecidableEq, Repr

structure Output where
  registrationActivated : Bool
  ussdMessageSent       : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationActivated
  post := fun i o => o.registrationActivated = i.registrationActivated ∧
                     o.ussdMessageSent = true

example : Spec.pre { registrationActivated := true, ussdMessageSent := false } ∧
          Spec.post { registrationActivated := true, ussdMessageSent := false }
                    { registrationActivated := true, ussdMessageSent := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registrationActivated := x.registrationActivated,
    ussdMessageSent := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
