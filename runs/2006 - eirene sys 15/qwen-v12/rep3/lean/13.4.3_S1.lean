import ContractForge
open ContractForge

-- 13.4.3/S1: The fixed network user will only receive emergency voice calls if designated a dispatcher or group member in any of the calls defined in the GSM GCR.
-- compiles: True · rejects_bad_example: True · checked: True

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
