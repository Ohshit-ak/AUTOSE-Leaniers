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
    i.taskingOrders.any (fun order => order = "ACKNOWLEDGE")) ∧
    (o.networkInterfaces.length > 0) ∧
    (o.launchRecovery = true)

example : Spec.pre { taskingOrders := ["ACKNOWLEDGE", "COORDINATE"] } ∧
          Spec.post { taskingOrders := ["ACKNOWLEDGE", "COORDINATE"] }
                    { taskingAcknowledged := true, networkInterfaces := ["LAN1", "LAN2"], launchRecovery := true } := by
  unfold Spec; decide

-- IMPL: The TCS interfaces with external systems via a local area network, 
--       processes tasking orders, and provides launch and recovery system interfaces.

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { taskingAcknowledged := decide (x.taskingOrders.any (fun order => order = "ACKNOWLEDGE")),
    networkInterfaces := List.mk "LAN1",
    launchRecovery := true }
