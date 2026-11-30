import ContractForge
open ContractForge

-- 3.1.7.3/S1: When the THEMAS system detects a request for an alarm, this process shall detect which of the two alarms are being requested.

-- L0 spec

structure Input where
  request : String
  deriving DecidableEq, Repr

structure Output where
  alarmRequested : Bool
  alarmType : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.request ≠ ""
  post := fun i o => (o.alarmRequested = true ↔
    (i.request = "alarm1" ∨ i.request = "alarm2")) ∧
    (o.alarmType = "alarm1" ↔ i.request = "alarm1") ∧
    (o.alarmType = "alarm2" ↔ i.request = "alarm2")

example : Spec.pre { request := "alarm1" } ∧
          Spec.post { request := "alarm1" }
                     { alarmRequested := true, alarmType := "alarm1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { alarmRequested := decide ((x.request = "alarm1" ∨ x.request = "alarm2")),
    alarmType := if x.request = "alarm1" then "alarm1" else if x.request = "alarm2" then "alarm2" else "none" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
