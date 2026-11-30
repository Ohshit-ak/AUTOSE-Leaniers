import ContractForge
open ContractForge

-- 4/audit-module/R2: Once the audit trail functionality has been activated, the System must track events without manual intervention, and store in the audit trail information about them.

-- L0 spec

structure Event where
  timestamp : Nat
  action    : String
  user      : String
  deriving DecidableEq, Repr

structure Input where
  activated : Bool
  events    : List Event
  deriving DecidableEq, Repr

structure Output where
  events    : List Event
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.activated = true
  post := fun i o => o.events.length = i.events.length + 1 ∧
                     ∃ e ∈ o.events, e.timestamp = i.events.length + 1 ∧
                     e.action ≠ "" ∧ e.user ≠ ""

example : Spec.pre { activated := true, events := [] } ∧
          Spec.post { activated := true, events := [] }
                    { events := [{ timestamp := 1, action := "logged in", user := "admin" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { events := x.events ++ [Event.timestamp x.events.length + 1 action := "logged in" user := "admin"] }
