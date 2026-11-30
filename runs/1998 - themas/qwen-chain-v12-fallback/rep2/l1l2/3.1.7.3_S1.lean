import ContractForge
open ContractForge

-- 3.1.7.3/S1: When the THEMAS system detects a request for an alarm, this process shall detect which of the two alarms are being requested.

-- L0 spec

structure Input where
  alarmType : String
  deriving DecidableEq, Repr

structure Output where
  alarmDetected : Bool
  alarmTypeDetected : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alarmType ≠ ""
  post := fun i o => (o.alarmDetected = true ↔ i.alarmType = "fire" ∨ i.alarmType = "smoke") ∧
                     (o.alarmDetected = true → o.alarmTypeDetected = i.alarmType)

example : Spec.pre { alarmType := "fire" } ∧
          Spec.post { alarmType := "fire" }
                    { alarmDetected := true, alarmTypeDetected := "fire" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { alarmDetected := decide (x.alarmType = "fire" ∨ x.alarmType = "smoke"),
    alarmTypeDetected := if x.alarmType = "fire" ∨ x.alarmType = "smoke" then x.alarmType else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
