import ContractForge
open ContractForge

-- 2.2.9.1/S1: Systems supporting OM should capture information such as the date and time of an activity, activity type, who initiated the activity, and contact information to generate activity logs for management purposes.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { dateTime := x.dateTime,
    activityType := x.activityType,
    initiator := x.initiator,
    contactInfo := x.contactInfo,
    logGenerated := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
