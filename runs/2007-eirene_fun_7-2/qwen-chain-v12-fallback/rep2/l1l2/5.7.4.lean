import ContractForge
open ContractForge

-- 5.7.4: 5.7.4 DSD alarm information shall be transmitted to the primary controller. (M)

-- L0 spec

structure DSDAlarm where
  info : String
  deriving DecidableEq, Repr

structure Input where
  alarms : List DSDAlarm
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alarms.length > 5
  post := fun i o => o.transmitted = true

example : Spec.pre { alarms := [{ info := "alarm1" }, { info := "alarm2" },
                                  { info := "alarm3" }, { info := "alarm4" },
                                  { info := "alarm5" }, { info := "alarm6" }] } ∧
          Spec.post { alarms := [{ info := "alarm1" }, { info := "alarm2" },
                                  { info := "alarm3" }, { info := "alarm4" },
                                  { info := "alarm5" }, { info := "alarm6" }] }
                    { transmitted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transmitted := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
