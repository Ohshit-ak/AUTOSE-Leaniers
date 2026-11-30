import ContractForge
open ContractForge

-- 3.3/S2: The TCS shall provide the capability to interface with equipment necessary to provide connectivity with standard DoD tactical (VHF, UHF, and UHF/VHF) radios, Mobile Subscriber Equipment, and military and commercial satellite communications equipment. [SSS285] The TCS shall interface with external mission tasking systems (e.g., receive tasking orders, coordinate mission certification). [SSS286] The TCS shall provide the system functionality necessary to interface with the data terminal. [SSS287] The TCS shall provide the system functionality to allow interfacing with external systems via a local area network. [SSS288] The TCS shall provide external interfaces to launch and recovery systems. [SSS289]

-- L0 spec

structure Input where
  taskingOrders : List String
  deriving DecidableEq, Repr

structure Output where
  taskingAcknowledged : Bool
  networkInterfaces : List String
  launchRecovery : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.taskingOrders.length > 0
  post := fun i o => (o.taskingAcknowledged = true ↔
    i.taskingOrders.all (fun order => order ≠ "")) ∧
    (o.networkInterfaces.length > 0 ↔
    ∃ interface ∈ i.taskingOrders, interface = "LAN") ∧
    o.launchRecovery = true

example : Spec.pre { taskingOrders := ["VHF", "UHF", "LAN"] } ∧
          Spec.post { taskingOrders := ["VHF", "UHF", "LAN"] }
                    { taskingAcknowledged := true, networkInterfaces := ["LAN"], launchRecovery := true } := by
  unfold Spec; decide
-- IMPL: The TCS interfaces with external mission tasking systems by receiving tasking orders and coordinating mission certification.
-- It provides network interfaces via a local area network and launches/recovery systems.

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { taskingAcknowledged := decide (x.taskingOrders.all (fun order => order ≠ "")),
    networkInterfaces := if x.taskingOrders.any (fun order => order = "LAN") then ["LAN"] else [],
    launchRecovery := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
