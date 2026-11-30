import ContractForge
open ContractForge

-- 7.2.2.24: 7.2.2.24 The radio shall provide a means for the user to terminate calls which he is authorised to terminate (ie all calls except broadcast or group calls not initiated by the user). (M) Shunting mode communications
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  initiator : String
  isBroadcast : Bool
  isGroup : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  authorizedUser : String
  deriving DecidableEq, Repr

structure Output where
  terminatedCalls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorizedUser ≠ ""
  post := fun i o =>
    (∀ c ∈ o.terminatedCalls, c.initiator = i.authorizedUser ∧ ¬c.isBroadcast ∧ ¬c.isGroup) ∧
    o.terminatedCalls.length ≤ i.calls.length ∧
    ∀ c ∈ i.calls, c.initiator = i.authorizedUser ∧ ¬c.isBroadcast ∧ ¬c.isGroup →
      c ∈ o.terminatedCalls

example : Spec.pre { calls := [{ initiator := "user1", isBroadcast := false, isGroup := false },
                                { initiator := "user2", isBroadcast := true, isGroup := false }],
                     authorizedUser := "user1" } ∧
          Spec.post { calls := [{ initiator := "user1", isBroadcast := false, isGroup := false },
                                 { initiator := "user2", isBroadcast := true, isGroup := false }],
                      authorizedUser := "user1" }
                    { terminatedCalls := [{ initiator := "user1", isBroadcast := false, isGroup := false }] } := by
  unfold Spec; decide
