import ContractForge
open ContractForge

-- 2.2.9.1/S1: Systems supporting OM should capture information such as the date and time of an activity, activity type, who initiated the activity, and contact information to generate activity logs for management purposes.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  dateTime : String
  activityType : String
  initiator : String
  contactInfo : String
  deriving DecidableEq, Repr

structure Output where
  dateTime : String
  activityType : String
  initiator : String
  contactInfo : String
  logGenerated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dateTime ≠ "" ∧ i.activityType ≠ "" ∧ i.initiator ≠ "" ∧ i.contactInfo ≠ ""
  post := fun i o => o.logGenerated = true ∧
                     (o.dateTime = i.dateTime ∧
                      o.activityType = i.activityType ∧
                      o.initiator = i.initiator ∧
                      o.contactInfo = i.contactInfo)

example : Spec.pre { dateTime := "2023-10-01 14:30", activityType := "Update", initiator := "Admin", contactInfo := "admin@example.com" } ∧
          Spec.post { dateTime := "2023-10-01 14:30", activityType := "Update", initiator := "Admin", contactInfo := "admin@example.com" }
                    { logGenerated := true, dateTime := "2023-10-01 14:30", activityType := "Update", initiator := "Admin", contactInfo := "admin@example.com" } := by
  unfold Spec; decide
