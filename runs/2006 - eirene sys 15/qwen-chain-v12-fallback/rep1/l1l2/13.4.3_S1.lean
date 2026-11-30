import ContractForge
open ContractForge

-- 13.4.3/S1: The fixed network user will only receive emergency voice calls if designated a dispatcher or group member in any of the calls defined in the GSM GCR.

-- L0 spec

structure Dispatcher where
  name : String
  deriving DecidableEq, Repr

structure Call where
  id      : Nat
  dispatchers : List Dispatcher
  groupMembers : List String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  user  : String
  deriving DecidableEq, Repr

structure Output where
  received : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ ""
  post := fun i o =>
    o.received = true ↔
    ∃ c ∈ i.calls, (c.dispatchers.any (fun d => d.name = i.user)) ∨
                   (c.groupMembers.contains i.user)

example : Spec.pre { calls := [{ id := 1, dispatchers := [{ name := "Alice" }], groupMembers := [] }],
                     user := "Bob" } ∧
          Spec.post { calls := [{ id := 1, dispatchers := [{ name := "Alice" }], groupMembers := [] }],
                      user := "Bob" }
                    { received := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { received := decide (∃ c ∈ x.calls, (c.dispatchers.any (fun d => d.name = x.user)) ∨
                   (c.groupMembers.contains x.user)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
