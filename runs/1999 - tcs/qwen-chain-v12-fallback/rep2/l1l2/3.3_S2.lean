import ContractForge
open ContractForge

-- 3.3/S2: The TCS shall provide the capability to interface with equipment necessary to provide connectivity with standard DoD tactical (VHF, UHF, and UHF/VHF) radios, Mobile Subscriber Equipment, and military and commercial satellite communications equipment. [SSS285] The TCS shall interface with external mission tasking systems (e.g., receive tasking orders, coordinate mission certification). [SSS286] The TCS shall provide the system functionality necessary to interface with the data terminal. [SSS287] The TCS shall provide the system functionality to allow interfacing with external systems via a local area network. [SSS288] The TCS shall provide external interfaces to launch and recovery systems. [SSS289]

-- L0 spec

structure Input where
  taskingOrders : List String
  deriving DecidableEq, Repr

structure Output where
  taskingAcknowledged : Bool
  networkInterfaces   : List String
  launchRecovery      : Bool
  deriving DecidableEq, Repr

-- IMPL: The TCS shall provide the capability to interface with equipment necessary to provide connectivity with standard DoD tactical (VHF, UHF, and UHF/VHF) radios, Mobile Subscriber Equipment, and military and commercial satellite communications equipment. The TCS shall interface with external mission tasking systems (e.g., receive tasking orders, coordinate mission certification). The TCS shall provide the system functionality necessary to interface with the data terminal. The TCS shall provide the system functionality to allow interfacing with external systems via a local area network. The TCS shall provide external interfaces to launch and recovery systems.

def Spec : Contract Input Output where
  pre  := fun i => i.taskingOrders.length > 0
  post := fun i o => o.taskingAcknowledged = true ∧
                     o.networkInterfaces.length > 0 ∧
                     o.launchRecovery = true ∧
                     o.networkInterfaces ≠ i.taskingOrders ∧
                     o.taskingAcknowledged = true ↔ i.taskingOrders.length > 0

example : Spec.pre { taskingOrders := ["Order1", "Order2"] } ∧
          Spec.post { taskingOrders := ["Order1", "Order2"] }
                    { taskingAcknowledged := true, networkInterfaces := ["IF1", "IF2"], launchRecovery := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { taskingAcknowledged := true,
    networkInterfaces := List.cons "IF1" x.taskingOrders,
    launchRecovery := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
