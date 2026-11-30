import ContractForge
open ContractForge

-- 2.5.2.4/S1: The system shall send a notification email to a Client Services email distribution list if the user is directed to the xxx error page.

-- L0 spec

structure Input where
  clientServicesEmails : List String
  deriving DecidableEq, Repr

structure Output where
  sentEmail : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.clientServicesEmails.length > 0
  post := fun i o => o.sentEmail = true ↔
    i.clientServicesEmails.length > 0

example : Spec.pre { clientServicesEmails := ["cs1@example.com", "cs2@example.com"] } ∧
          Spec.post { clientServicesEmails := ["cs1@example.com", "cs2@example.com"] }
                    { sentEmail := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentEmail := decide (x.clientServicesEmails.length > 0) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
