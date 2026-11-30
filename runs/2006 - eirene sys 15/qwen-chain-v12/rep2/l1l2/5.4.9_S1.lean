import ContractForge
open ContractForge

-- 5.4.9/S1: Upon detection (automatically or based on a list stored in the Cab radio) of the additional on-train functions for equipment physically connected to the Cab radio, a USSD message (see section 11) shall be sent by the Cab radio after activation of the registration or deregistration function.

-- L0 spec

structure Input where
  functions : List String
  registered : Bool
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered = true ∨ i.functions.any (fun f => f = "USSD")
  post := fun i o => (o.sent = true ↔
    (i.registered = true ∧ i.functions.any (fun f => f = "USSD")) ∨
    (i.registered = false ∧ i.functions.any (fun f => f = "USSD" ∧ f ≠ "USSD")))

example : Spec.pre { functions := ["USSD", "GPS"], registered := true } ∧
          Spec.post { functions := ["USSD", "GPS"], registered := true }
                    { sent := true, message := "USSD message sent" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sent := decide ((x.registered = true ∧ x.functions.any (fun f => f = "USSD")) ∨
    (x.registered = false ∧ x.functions.any (fun f => f = "USSD" ∧ f ≠ "USSD"))),
    message := "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
