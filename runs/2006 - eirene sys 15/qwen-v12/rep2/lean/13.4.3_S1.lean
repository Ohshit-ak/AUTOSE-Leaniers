import ContractForge
open ContractForge

-- 13.4.3/S1: The fixed network user will only receive emergency voice calls if designated a dispatcher or group member in any of the calls defined in the GSM GCR.
-- compiles: True · rejects_bad_example: True · checked: True

structure User where
  isDispatcher : Bool
  groupMembers : List String
  deriving DecidableEq, Repr

structure Call where
  callerID   : String
  isDispatcher : Bool
  groupMembers : List String
  deriving DecidableEq, Repr

structure Input where
  user  : User
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  received : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => 
    (o.received = true ↔ 
      ∃ c ∈ i.calls, i.user.isDispatcher = true ∨ i.user.groupMembers.contains c.callerID)

example : Spec.pre { user := { isDispatcher := true, groupMembers := ["member1"] },
                     calls := [{ callerID := "member1", isDispatcher := false, groupMembers := [] },
                               { callerID := "member2", isDispatcher := false, groupMembers := [] }] } ∧
          Spec.post { user := { isDispatcher := true, groupMembers := ["member1"] },
                      calls := [{ callerID := "member1", isDispatcher := false, groupMembers := [] },
                                { callerID := "member2", isDispatcher := false, groupMembers := [] }] }
                    { received := true } := by
  unfold Spec; decide
