import ContractForge
open ContractForge

-- 5.5.24/S1: Calls shall be able to be terminated by either party subject to the requirements shown in tables 5A-2 and 5A-3.
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  caller   : String
  receiver : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  calls   : List Call
  caller  : String
  receiver: String
  deriving DecidableEq, Repr

structure Output where
  calls   : List Call
  deriving DecidableEq, Repr

-- A call can be terminated if the caller or receiver decides to end it.
-- The call status must be "active" for it to be terminated.
def CanTerminate (c : Call) : Bool :=
  c.status == "active"

def Spec : Contract Input Output where
  pre  := fun i => i.caller ≠ "" ∧ i.receiver ≠ "" ∧
                (∀ c ∈ i.calls, (c.caller = i.caller ∨ c.receiver = i.receiver) → CanTerminate c → c.status = "active")
  post := fun i o => (o.calls = i.calls.filter (fun c => (c.caller = i.caller ∨ c.receiver = i.receiver) →
    CanTerminate c → c.status = "terminated")) ∧
    (o.calls.length ≤ i.calls.length)

example : Spec.pre { calls := [{ caller := "Alice", receiver := "Bob", status := "active" }], caller := "Alice", receiver := "Bob" } ∧ Spec.post { calls := [{ caller := "Alice", receiver := "Bob", status := "active" }], caller := "Alice", receiver := "Bob" } { calls := [] } := by
  unfold Spec; decide
