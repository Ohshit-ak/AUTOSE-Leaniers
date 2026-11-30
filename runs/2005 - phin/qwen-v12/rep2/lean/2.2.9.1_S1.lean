import ContractForge
open ContractForge

-- 2.2.9.1/S1: Systems supporting OM should capture information such as the date and time of an activity, activity type, who initiated the activity, and contact information to generate activity logs for management purposes.
-- compiles: True · rejects_bad_example: None · checked: True

structure Activity where
  date    : String
  time    : String
  activityType : String
  initiatedBy : String
  contactInfo : String
  deriving DecidableEq, Repr

structure Input where
  date    : String
  time    : String
  activityType : String
  initiatedBy : String
  contactInfo : String
  deriving DecidableEq, Repr

structure Output where
  logEntry : Activity
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.date ≠ "" ∧ i.time ≠ "" ∧ i.activityType ≠ "" ∧ i.initiatedBy ≠ "" ∧ i.contactInfo ≠ ""
  post := fun i o => o.logEntry.date = i.date ∧
                     o.logEntry.time = i.time ∧
                     o.logEntry.activityType = i.activityType ∧
                     o.logEntry.initiatedBy = i.initiatedBy ∧
                     o.logEntry.contactInfo = i.contactInfo

example : Spec.pre { date := "2023-10-01", time := "14:30", activityType := "Update", initiatedBy := "admin", contactInfo := "admin@example.com" } ∧
          Spec.post { date := "2023-10-01", time := "14:30", activityType := "Update", initiatedBy := "admin", contactInfo := "admin@example.com" }
                    { logEntry := { date := "2023-10-01", time := "14:30", activityType := "Update", initiatedBy := "admin", contactInfo := "admin@example.com" } } := by
  unfold Spec; decide
