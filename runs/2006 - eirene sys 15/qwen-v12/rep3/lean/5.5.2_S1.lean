import ContractForge
open ContractForge

-- 5.5.2/S1: The sequence of actions for a mobile terminated call to a driver shall be as follows: (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Call where
  callId : Nat
  driverId : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  callId : Nat
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => o.calls.length = i.calls.length ∧
                     (∀ c ∈ o.calls, c.callId = i.callId ∧
                      (c.status = "accepted" ↔ i.callId = 5) ∧
                      (c.status = "rejected" ↔ i.callId ≠ 5))

example : Spec.pre { calls := [{ callId := 5, driverId := 10, status := "pending" }],
                     callId := 5 } ∧
          Spec.post { calls := [{ callId := 5, driverId := 10, status := "accepted" }],
                      callId := 5 }
                    { calls := [{ callId := 5, driverId := 10, status := "accepted" }] } := by
  unfold Spec; decide
