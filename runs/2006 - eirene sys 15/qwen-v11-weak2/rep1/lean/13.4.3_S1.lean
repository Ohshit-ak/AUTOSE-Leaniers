import ContractForge
open ContractForge

-- 13.4.3/S1: The fixed network user will only receive emergency voice calls if designated a dispatcher or group member in any of the calls defined in the GSM GCR.
-- compiles: True · rejects_bad_example: True · checked: True

structure Dispatcher where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure EmergencyCall where
  id : Nat
  dispatchers : List Nat
  groupMembers : List Nat
  deriving DecidableEq, Repr

structure Input where
  calls : List EmergencyCall
  user : Nat
  deriving DecidableEq, Repr

structure Output where
  received : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.received = true ↔
    ∃ call ∈ i.calls, call.dispatchers.contains i.user ∨ call.groupMembers.contains i.user

example : Spec.pre { calls := [{ id := 1, dispatchers := [1, 2], groupMembers := [3] }],
                     user := 2 } ∧
          Spec.post { calls := [{ id := 1, dispatchers := [1, 2], groupMembers := [3] }],
                      user := 2 } { received := true } := by
  unfold Spec; decide
