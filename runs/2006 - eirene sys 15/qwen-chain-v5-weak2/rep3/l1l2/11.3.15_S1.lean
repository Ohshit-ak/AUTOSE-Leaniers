import ContractForge
open ContractForge

-- 11.3.15/S1: Deregistration of a functional number shall not be carried out until registration of the functional number has been carried out and confirmed as being successful.

-- L0 spec

structure FunctionalNumber where
  id : Nat
  registrationStatus : String
  deregistrationStatus : String
  deriving DecidableEq, Repr

structure Input where
  fn : FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  deregistered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.fn.registrationStatus = "registered and confirmed"
  post := fun i o => (o.deregistered = true ↔
    i.fn.deregistrationStatus = "deregistered" ∧
    i.fn.registrationStatus = "registered and confirmed")

example : Spec.pre { fn := { id := 1, registrationStatus := "registered and confirmed", deregistrationStatus := "not deregistered" } } ∧
          Spec.post { fn := { id := 1, registrationStatus := "registered and confirmed", deregistrationStatus := "not deregistered" } }
                    { deregistered := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { deregistered := decide (x.fn.deregistrationStatus = "deregistered" ∧
    x.fn.registrationStatus = "registered and confirmed") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
