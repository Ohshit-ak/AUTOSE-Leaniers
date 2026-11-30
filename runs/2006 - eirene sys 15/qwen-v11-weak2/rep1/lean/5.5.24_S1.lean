import ContractForge
open ContractForge

-- 5.5.24/S1: Calls shall be able to be terminated by either party subject to the requirements shown in tables 5A-2 and 5A-3.
-- compiles: False · rejects_bad_example: None · checked: False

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

-- The call is either being initiated or is ongoing.
def CallStatus (c : Call) : Bool :=
  c.status = "initiating" ∨ c.status = "ongoing"

-- The caller is terminating the call.
def Terminating (i : Input) : Bool :=
  i.caller = i.calls.map (fun c => c.caller).head.getD ""

def Spec : Contract Input Output where
  pre  := fun i => i.calling = true ∧ i.caller ≠ "" ∧ i.calls.Nodup ∧
               i.calls.any (CallStatus ∘ Call)
  post := fun i o => (o.calls = i.calls ∧
                      (i.terminating = true →
                       ∃ c ∈ i.calls, c.caller = i.caller ∧
                       (c.status = "initiating" → c.status := "terminated") ∧
                       (c.status = "ongoing" → c.status := "terminated")))

example : Spec.pre { calls := [{ caller := "Alice", callee := "Bob", status := "initiating" },
                               { caller := "Charlie", callee := "Dave", status := "ongoing" }],
                     caller := "Alice", terminating := true } ∧
          Spec.post { calls := [{ caller := "Alice", callee := "Bob", status := "terminated" },
                                 { caller := "Charlie", callee := "Dave", status := "ongoing" }],
                      caller := "Alice" } := by
  unfold Spec; decide
