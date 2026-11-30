import ContractForge
open ContractForge

-- 2.2.9.1/S1: Systems supporting OM should capture information such as the date and time of an activity, activity type, who initiated the activity, and contact information to generate activity logs for management purposes.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  date    : String
  time    : String
  activityType : String
  initiator : String
  contactInfo : String
  deriving DecidableEq, Repr

structure Output where
  date    : String
  time    : String
  activityType : String
  initiator : String
  contactInfo : String
  logged   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    i.date ≠ "" ∧
    i.time ≠ "" ∧
    i.activityType ≠ "" ∧
    i.initiator ≠ "" ∧
    i.contactInfo ≠ ""
  post := fun i o => 
    o.logged = true ∧
    o.date = i.date ∧
    o.time = i.time ∧
    o.activityType = i.activityType ∧
    o.initiator = i.initiator ∧
    o.contactInfo = i.contactInfo

example : Spec.pre { date := "2023-10-01", time := "14:30", activityType := "log", 
                     initiator := "admin", contactInfo := "admin@example.com" } ∧
          Spec.post { date := "2023-10-01", time := "14:30", activityType := "log", 
                      initiator := "admin", contactInfo := "admin@example.com" }
                    { logged := true, date := "2023-10-01", time := "14:30", 
                      activityType := "log", initiator := "admin", contactInfo := "admin@example.com" } := by
  unfold Spec; decide
