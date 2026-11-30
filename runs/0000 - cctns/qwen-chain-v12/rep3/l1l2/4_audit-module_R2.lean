import ContractForge
open ContractForge

-- 4/audit-module/R2: Once the audit trail functionality has been activated, the System must track events without manual intervention, and store in the audit trail information about them.

-- L0 spec

structure Event where
  name   : String
  details: String
  deriving DecidableEq, Repr

structure Input where
  activated : Bool
  events    : List Event
  deriving DecidableEq, Repr

structure Output where
  storedEvents : List Event
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.activated = true
  post := fun i o => o.storedEvents = i.events

example : Spec.pre { activated := true, events := [{ name := "login", details := "user1" }] } ∧
          Spec.post { activated := true, events := [{ name := "login", details := "user1" }] }
                     { storedEvents := [{ name := "login", details := "user1" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { storedEvents := x.events }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
