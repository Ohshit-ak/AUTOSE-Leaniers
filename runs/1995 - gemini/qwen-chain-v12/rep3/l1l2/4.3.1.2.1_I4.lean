import ContractForge
open ContractForge

-- 4.3.1.2.1/I4: Record Support, Device Support, and Device Drivers In order to remove record specific knowledge from database access, each record type has an associated record support module. Similarly, in order to remove device specific knowledge from record support, each record type can have a set of device support modules. If the method of accessing hardware is complicated, a device driver can be provided to shield the device support modules. Many record types, in particular all types not associated with hardware, do not have device support or drivers. The IOC software is designed so that the database access layer knows nothing about the record support layer other than how to call it. The record support layer in turn knows nothing about it's device support layer other than how to call it. Similarly the only thing a device support layer knows about it's associated driver is how to call it. This design allows a particular installation and even a particular IOC within an installation to choose the set of record types, device types, and drivers it wishes to use. The remainder of the IOC system software is unaffected. Every record support module must provide a record processing routine. It is this routine that is called by the database scanners. Record processing consists of some combination of a standard set of functions.

-- L0 spec

structure RecordSupport where
  recordType : String
  recordProcessingRoutine : String
  recordProcessingRoutineCalled : Bool
  deriving DecidableEq, Repr

structure DeviceSupport where
  deviceType : String
  recordType : String
  deviceProcessingRoutine : String
  deviceProcessingRoutineCalled : Bool
  deriving DecidableEq, Repr

structure DeviceDriver where
  deviceType : String
  deviceProcessingRoutine : String
  deviceProcessingRoutineCalled : Bool
  deriving DecidableEq, Repr

structure Input where
  recordSupports : List RecordSupport
  deviceSupports : List DeviceSupport
  deviceDrivers  : List DeviceDriver
  deriving DecidableEq, Repr

structure Output where
  recordProcessingRoutineCalled : Bool
  deviceProcessingRoutineCalled : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.recordSupports.Nodup && i.deviceSupports.Nodup && i.deviceDrivers.Nodup
  post := fun i o =>
    o.recordProcessingRoutineCalled = true ↔
    ∃ rs ∈ i.recordSupports, rs.recordType = "hardware" ∧
    ∃ ds ∈ i.deviceSupports, ds.deviceType = rs.recordType ∧
    ∃ dd ∈ i.deviceDrivers, dd.deviceType = rs.recordType ∧
    dd.deviceProcessingRoutineCalled = true

example : Spec.pre { recordSupports := [{ recordType := "temperature", recordProcessingRoutine := "processTemp", recordProcessingRoutineCalled := true }], deviceSupports := [{ deviceType := "temperature", recordType := "temperature", deviceProcessingRoutine := "processTemp", deviceProcessingRoutineCalled := true }], deviceDrivers := [{ deviceType := "temperature", deviceProcessingRoutine := "processTemp", deviceProcessingRoutineCalled := true }] } ∧ Spec.post { recordSupports := [{ recordType := "temperature", recordProcessingRoutine := "processTemp", recordProcessingRoutineCalled := true }], deviceSupports := [{ deviceType := "temperature", recordType := "temperature", deviceProcessingRoutine := "processTemp", deviceProcessingRoutineCalled := true }], deviceDrivers := [{ deviceType := "temperature", deviceProcessingRoutine := "processTemp", deviceProcessingRoutineCalled := true }] } { recordProcessingRoutineCalled := false, deviceProcessingRoutineCalled := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { recordProcessingRoutineCalled := decide (∃ rs ∈ x.recordSupports, rs.recordType = "hardware" ∧
    ∃ ds ∈ x.deviceSupports, ds.deviceType = rs.recordType ∧
    ∃ dd ∈ x.deviceDrivers, dd.deviceType = rs.recordType ∧
    dd.deviceProcessingRoutineCalled = true),
    deviceProcessingRoutineCalled := false }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
