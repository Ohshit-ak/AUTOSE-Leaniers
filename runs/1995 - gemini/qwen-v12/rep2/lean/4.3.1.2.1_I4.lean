import ContractForge
open ContractForge

-- 4.3.1.2.1/I4: Record Support, Device Support, and Device Drivers In order to remove record specific knowledge from database access, each record type has an associated record support module. Similarly, in order to remove device specific knowledge from record support, each record type can have a set of device support modules. If the method of accessing hardware is complicated, a device driver can be provided to shield the device support modules. Many record types, in particular all types not associated with hardware, do not have device support or drivers. The IOC software is designed so that the database access layer knows nothing about the record support layer other than how to call it. The record support layer in turn knows nothing about it's device support layer other than how to call it. Similarly the only thing a device support layer knows about it's associated driver is how to call it. This design allows a particular installation and even a particular IOC within an installation to choose the set of record types, device types, and drivers it wishes to use. The remainder of the IOC system software is unaffected. Every record support module must provide a record processing routine. It is this routine that is called by the database scanners. Record processing consists of some combination of a standard set of functions.
-- compiles: False · rejects_bad_example: None · checked: False

structure RecordSupport where
  recordType : String
  recordProcessingRoutine : String → Prop
  deriving DecidableEq, Repr

structure DeviceSupport where
  deviceType : String
  deviceProcessingRoutine : String → Prop
  deriving DecidableEq, Repr

structure DeviceDriver where
  hardwareAccessMethod : String
  shieldingRoutine : String → Prop
  deriving DecidableEq, Repr

structure Input where
  recordSupports : List RecordSupport
  deviceSupports : List DeviceSupport
  deviceDrivers  : List DeviceDriver
  recordType     : String
  deviceType     : String
  deriving DecidableEq, Repr

structure Output where
  recordProcessingOutcome : Prop
  deviceProcessingOutcome : Prop
  hardwareAccessOutcome   : Prop
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.recordType ≠ "" ∧ i.deviceType ≠ ""
  post := fun i o =>
    (∃ rs ∈ i.recordSupports, rs.recordType = i.recordType ∧
      rs.recordProcessingRoutine i.recordType = true) ∧
    (∃ ds ∈ i.deviceSupports, ds.deviceType = i.recordType ∧
      (∃ dd ∈ i.deviceDrivers, dd.hardwareAccessMethod = ds.deviceType ∧
        ds.deviceProcessingRoutine i.deviceType ↔ dd.shieldingRoutine i.deviceType = true))

example : Spec.pre { recordSupports := [{ recordType := "temp", recordProcessingRoutine := fun _ => true }],
                     deviceSupports := [{ deviceType := "temp", deviceProcessingRoutine := fun _ => true }],
                     deviceDrivers := [{ hardwareAccessMethod := "temp", shieldingRoutine := fun _ => true }],
                     recordType := "temp", deviceType := "temp" } ∧
          Spec.post { recordSupports := [{ recordType := "temp", recordProcessingRoutine := fun _ => true }],
                      deviceSupports := [{ deviceType := "temp", deviceProcessingRoutine := fun _ => true }],
                      deviceDrivers := [{ hardwareAccessMethod := "temp", shieldingRoutine := fun _ => true }],
                      recordType := "temp", deviceType := "temp" }
                    { recordProcessingOutcome := true, deviceProcessingOutcome := true, hardwareAccessOutcome := true } := by
  unfold Spec; decide
