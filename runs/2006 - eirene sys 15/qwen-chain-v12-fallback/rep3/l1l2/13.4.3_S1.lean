import ContractForge
open ContractForge

-- 13.4.3/S1: The fixed network user will only receive emergency voice calls if designated a dispatcher or group member in any of the calls defined in the GSM GCR.

-- L0 spec

structure Dispatcher where
  username : String
  group    : String
  deriving DecidableEq, Repr

structure Call where
  dispatcher : String
  group      : String
  deriving DecidableEq, Repr

structure Input where
  dispatcher   : String
  group        : String
  calls       : List Call
  deriving DecidableEq, Repr

structure Output where
  received : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dispatcher ≠ "" ∧ i.group ≠ ""
  post := fun i o =>
    o.received = true ↔
    ∃ c ∈ i.calls, (c.dispatcher = i.dispatcher ∨ c.group = i.group)

example : Spec.pre { dispatcher := "john", group := "A1", calls := [{ dispatcher := "john", group := "A1" }, { dispatcher := "jane", group := "A2" }] } ∧
          Spec.post { dispatcher := "john", group := "A1", calls := [{ dispatcher := "john", group := "A1" }, { dispatcher := "jane", group := "A2" }] }
                    { received := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { received := decide (∃ c ∈ x.calls, (c.dispatcher = x.dispatcher ∨ c.group = x.group)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
