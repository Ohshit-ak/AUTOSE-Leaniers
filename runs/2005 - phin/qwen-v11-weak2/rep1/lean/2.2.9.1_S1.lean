import ContractForge
open ContractForge

-- 2.2.9.1/S1: Systems supporting OM should capture information such as the date and time of an activity, activity type, who initiated the activity, and contact information to generate activity logs for management purposes.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  date       : String
  time       : String
  activity   : String
  initiator  : String
  contact    : String
  deriving DecidableEq, Repr

structure Output where
  logged     : Bool
  date       : String
  time       : String
  activity   : String
  initiator  : String
  contact    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.date ≠ "" ∧ i.time ≠ "" ∧ i.activity ≠ "" ∧ i.initiator ≠ "" ∧ i.contact ≠ ""
  post := fun i o => o.logged = true ∧
                     o.date = i.date ∧
                     o.time = i.time ∧
                     o.activity = i.activity ∧
                     o.initiator = i.initiator ∧
                     o.contact = i.contact

example : Spec.pre { date := "2023-10-05", time := "14:30", activity := "System Update", initiator := "admin", contact := "admin@example.com" } ∧
          Spec.post { date := "2023-10-05", time := "14:30", activity := "System Update", initiator := "admin", contact := "admin@example.com" }
                    { logged := true, date := "2023-10-05", time := "14:30", activity := "System Update", initiator := "admin", contact := "admin@example.com" } := by
  unfold Spec; decide
