import ContractForge
open ContractForge

-- 5.4.9/S1: Upon detection (automatically or based on a list stored in the Cab radio) of the additional on-train functions for equipment physically connected to the Cab radio, a USSD message (see section 11) shall be sent by the Cab radio after activation of the registration or deregistration function.

-- L0 spec

structure Input where
  functions : List String
  deregistration : Bool
  deriving DecidableEq, Repr

structure Output where
  messageSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functions ≠ []
  post := fun i o => (o.messageSent = true ↔
    (i.deregistration = true → i.functions.contains "deregistration") ∧
    (i.deregistration = false → i.functions.contains "registration"))

example : Spec.pre { functions := ["registration", "deregistration"], deregistration := true } ∧
          Spec.post { functions := ["registration", "deregistration"], deregistration := true }
                    { messageSent := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { messageSent := decide ((x.deregistration = true → x.functions.contains "deregistration") ∧
    (x.deregistration = false → x.functions.contains "registration")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
