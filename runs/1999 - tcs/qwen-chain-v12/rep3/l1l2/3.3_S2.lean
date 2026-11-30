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
  launchRecoveryStatus : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.taskingOrders.length > 0
  post := fun i o => o.taskingAcknowledged = true ↔
    ∃ order ∈ i.taskingOrders, order ≠ "" ∧
    o.networkInterfaces.length > 0 ∧
    o.launchRecoveryStatus = true

example : Spec.pre { taskingOrders := ["order1", "order2"] } ∧
          Spec.post { taskingOrders := ["order1", "order2"] }
                    { taskingAcknowledged := true, networkInterfaces := ["interface1", "interface2"], launchRecoveryStatus := true } := by
  unfold Spec; decide
-- IMPL: The TCS processes tasking orders, establishes network interfaces, and updates launch/recovery status.

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { taskingAcknowledged := true,
    networkInterfaces := x.taskingOrders,
    launchRecoveryStatus := true }
