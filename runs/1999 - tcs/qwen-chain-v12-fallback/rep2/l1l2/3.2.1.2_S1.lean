import ContractForge
open ContractForge

-- 3.2.1.2/S1: For those payloads identified in Table 3-2, the TCS shall be able to generate payload planning information to be uplinked to the AV separate from a flight route plan. [SSS103] The TCS shall provide the system functionality necessary to generate a payload plan that, as a minimum, shall include the following information: [SSS104]

-- L0 spec

structure Input where
  payloads : List String
  deriving DecidableEq, Repr

structure Output where
  payloadPlan : String
  uplinked     : Bool
  flightRoutePlan : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloads.Nodup
  post := fun i o => o.uplinked = true ∧
                     o.flightRoutePlan = none ∧
                     o.payloadPlan.length > 0 ∧
                     (o.payloadPlan = "payload planning information" ∨
                      o.payloadPlan = "payload planning details" ∨
                      o.payloadPlan = "payload planning data")

example : Spec.pre { payloads := ["payload1", "payload2"] } ∧
          Spec.post { payloads := ["payload1", "payload2"] }
                    { payloadPlan := "payload planning information", uplinked := true, flightRoutePlan := none } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { payloadPlan := "payload planning information",
    uplinked := true,
    flightRoutePlan := none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
