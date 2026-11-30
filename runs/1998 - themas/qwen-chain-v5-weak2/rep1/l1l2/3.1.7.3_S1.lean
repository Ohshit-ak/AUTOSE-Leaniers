import ContractForge
open ContractForge

-- 3.1.7.3/S1: When the THEMAS system detects a request for an alarm, this process shall detect which of the two alarms are being requested.

-- L0 spec

structure Input where
  alarmType : String
  deriving DecidableEq, Repr

structure Output where
  isFireAlarm : Bool
  isSmokeAlarm : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alarmType ≠ ""
  post := fun i o => 
    (o.isFireAlarm = true ↔ i.alarmType = "fire") ∧
    (o.isSmokeAlarm = true ↔ i.alarmType = "smoke") ∧
    o.isFireAlarm = false ∨ o.isSmokeAlarm = false

example : Spec.pre { alarmType := "fire" } ∧ 
          Spec.post { alarmType := "fire" }
                    { isFireAlarm := true, isSmokeAlarm := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  isFireAlarm : Bool
  isSmokeAlarm : Bool
  alarmType : String
  deriving DecidableEq, Repr

def FireAlarmContract : Contract Input Mid where
  pre  := fun i => i.alarmType ≠ ""
  post := fun i m => (m.isFireAlarm = (i.alarmType = "fire") ∧ m.isSmokeAlarm = false) ∧ m.alarmType = i.alarmType

def DetermineSmokeAlarmContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.isFireAlarm = m.isFireAlarm) ∧
    (o.isSmokeAlarm = true ↔ m.isFireAlarm = false ∧ m.alarmType = "smoke")

theorem po1 : Contract.Compatible FireAlarmContract DetermineSmokeAlarmContract := by
  discharge_po1 [FireAlarmContract, DetermineSmokeAlarmContract, Spec]

theorem po2 : Contract.Refines (FireAlarmContract.seq DetermineSmokeAlarmContract) Spec := by
  discharge_po2 [FireAlarmContract, DetermineSmokeAlarmContract, Spec]

-- L2 FireAlarmContract (success=True)

def FireAlarmContractImpl (x : Input) : Mid :=
  { isFireAlarm := x.alarmType = "fire",
    isSmokeAlarm := false,
    alarmType := x.alarmType }

theorem FireAlarmContractImpl_ok : FireAlarmContract.Satisfies FireAlarmContractImpl := by
  discharge_po3 [FireAlarmContract, FireAlarmContractImpl]

-- L2 DetermineSmokeAlarmContract (success=True)

def DetermineSmokeAlarmContractImpl (x : Mid) : Output :=
  { isFireAlarm := x.isFireAlarm,
    isSmokeAlarm := decide (x.isFireAlarm = false ∧ x.alarmType = "smoke") }

theorem DetermineSmokeAlarmContractImpl_ok : DetermineSmokeAlarmContract.Satisfies DetermineSmokeAlarmContractImpl := by
  discharge_po3 [DetermineSmokeAlarmContract, DetermineSmokeAlarmContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineSmokeAlarmContractImpl ∘ FireAlarmContractImpl) :=
  Contract.system_sound po1 po2 FireAlarmContractImpl_ok DetermineSmokeAlarmContractImpl_ok
