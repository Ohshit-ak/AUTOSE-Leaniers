import ContractForge
open ContractForge

-- 5.5.2/S1: The sequence of actions for a mobile terminated call to a driver shall be as follows: (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Call where
  callerID : String
  driverID : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => o.calls = i.calls ∧
                     (o.calls.any (fun c => c.status = "accepted" ↔
                                            c.callerID ≠ c.driverID ∧
                                            c.status = "pending")) ∧
                     (o.calls.any (fun c => c.status = "rejected" ↔
                                            c.callerID = c.driverID))

example : Spec.pre { calls := [{ callerID := "A1", driverID := "B2", status := "pending" },
                                { callerID := "B2", driverID := "B2", status := "rejected" }] } ∧
          Spec.post { calls := [{ callerID := "A1", driverID := "B2", status := "pending" },
                                 { callerID := "B2", driverID := "B2", status := "rejected" }] }
                    { calls := [{ callerID := "A1", driverID := "B2", status := "pending" },
                                { callerID := "B2", driverID := "B2", status := "rejected" }] } := by
  unfold Spec; decide
