import ContractForge
open ContractForge

-- 5.5.24/S1: Calls shall be able to be terminated by either party subject to the requirements shown in tables 5A-2 and 5A-3.
-- compiles: True · rejects_bad_example: None · checked: False

structure Call where
  caller   : String
  callee   : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  calls    : List Call
  caller   : String
  terminating : Bool
  deriving DecidableEq, Repr

structure Output where
  calls    : List Call
  deriving DecidableEq, Repr

-- The call is active and not already terminated
def ActiveCall (i : Input) (c : Call) : Bool :=
  c.status == "active" ∧ ¬(c.caller = i.caller ∧ c.status = "terminated")

-- The call is active and the caller is terminating it
def CallerTerminating (i : Input) (c : Call) : Bool :=
  ActiveCall i c ∧ i.caller = c.caller ∧ i.terminating

-- The call is active and the callee is terminating it
def CalleeTerminating (i : Input) (c : Call) : Bool :=
  ActiveCall i c ∧ i.caller ≠ c.caller ∧ i.terminating

def Spec : Contract Input Output where
  pre  := fun i => i.caller ≠ ""
  post := fun i o => (o.calls.length = i.calls.length ∧
    ∀ c ∈ i.calls, (c.caller = i.caller ∧ c.status = "terminated" ↔
      (i.terminating ∧ (i.caller = c.caller ∨ i.caller = c.callee))) ∧
    (o.calls.contains c ↔ i.calls.contains c))

example : Spec.pre { calls := [{ caller := "Alice", callee := "Bob", status := "active" }],
                     caller := "Alice", terminating := true } ∧
          Spec.post { calls := [{ caller := "Alice", callee := "Bob", status := "terminated" }],
                      caller := "Alice", terminating := true }
                    { calls := [{ caller := "Alice", callee := "Bob", status := "terminated" }] } := by
  unfold Spec; decide
