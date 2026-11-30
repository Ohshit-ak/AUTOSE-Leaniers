import ContractForge
open ContractForge

-- 13.4.3/S1: The fixed network user will only receive emergency voice calls if designated a dispatcher or group member in any of the calls defined in the GSM GCR.
-- compiles: True · rejects_bad_example: True · checked: True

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
