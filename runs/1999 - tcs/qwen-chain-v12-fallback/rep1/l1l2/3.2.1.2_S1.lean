import ContractForge
open ContractForge

-- 3.2.1.2/S1: For those payloads identified in Table 3-2, the TCS shall be able to generate payload planning information to be uplinked to the AV separate from a flight route plan. [SSS103] The TCS shall provide the system functionality necessary to generate a payload plan that, as a minimum, shall include the following information: [SSS104]

-- L0 spec

structure Payload where
  name     : String
  priority : Nat
  duration : Nat
  deriving DecidableEq, Repr

structure FlightRoute where
  name    : String
  length  : Nat
  deriving DecidableEq, Repr

structure Input where
  payloads : List Payload
  route    : Option FlightRoute
  deriving DecidableEq, Repr

structure Output where
  payloadPlan : List Payload
  routePlan   : Option FlightRoute
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloads.Nodup
  post := fun i o => (o.payloadPlan.length = i.payloads.length ∧
                      ∀ p ∈ o.payloadPlan, ∃ p' ∈ i.payloads, p = p' ∧
                      o.routePlan = i.route) ∨
                     (o.payloadPlan.length = 0 ∧
                      o.routePlan = i.route)

example : Spec.pre { payloads := [{ name := "P1", priority := 1, duration := 10 },
                                   { name := "P2", priority := 2, duration := 20 }],
                     route := some { name := "R1", length := 100 } } ∧
          Spec.post { payloads := [{ name := "P1", priority := 1, duration := 10 },
                                   { name := "P2", priority := 2, duration := 20 }],
                      route := some { name := "R1", length := 100 } }
                    { payloadPlan := [], routePlan := some { name := "R1", length := 100 } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { payloadPlan := x.payloads, routePlan := x.route }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
