import ContractForge
open ContractForge

-- 5.4.2/S1: Upon switch on, the Cab radio shall be registered with a mobile network (see section 10.5).

-- L0 spec

structure Input where
  registrationStatus : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network : String
  registrationStatus : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationStatus ≠ ""
  post := fun i o => o.registered = true ∧
                     (o.network = "mobile" ↔ o.registered = true) ∧
                     i.registrationStatus = o.registrationStatus

example : Spec.pre { registrationStatus := "registered" } ∧
          Spec.post { registrationStatus := "registered" }
                    { registered := true, network := "mobile", registrationStatus := "registered" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registered := true,
    network := "mobile",
    registrationStatus := x.registrationStatus }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
