import ContractForge
open ContractForge

-- 5.4.7/S1: Upon activation of the registration function, a USSD message (see section 11) shall be sent by the Cab radio.

-- L0 spec

structure Input where
  activated : Bool
  deriving DecidableEq, Repr

structure Output where
  sentUSSD : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.activated = true
  post := fun i o => o.sentUSSD = true

example : Spec.pre { activated := true } ∧
          Spec.post { activated := true } { sentUSSD := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentUSSD := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
