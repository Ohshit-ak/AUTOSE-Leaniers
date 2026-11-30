import ContractForge
open ContractForge

-- 5/S6: The core services, support layer and security and access control components can be deployed as standard components with necessary configuration changes.

-- L0 spec

structure Input where
  coreServicesConfig : String
  supportLayerConfig : String
  securityAccessConfig : String
  deriving DecidableEq, Repr

structure Output where
  deployedCoreServices : Bool
  deployedSupportLayer : Bool
  deployedSecurityAccess : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coreServicesConfig ≠ "" ∧
                   i.supportLayerConfig ≠ "" ∧
                   i.securityAccessConfig ≠ ""
  post := fun i o => o.deployedCoreServices = true ∧
                     o.deployedSupportLayer = true ∧
                     o.deployedSecurityAccess = true

example : Spec.pre { coreServicesConfig := "config1", supportLayerConfig := "config2",
                     securityAccessConfig := "config3" } ∧
          Spec.post { coreServicesConfig := "config1", supportLayerConfig := "config2",
                      securityAccessConfig := "config3" }
                    { deployedCoreServices := true, deployedSupportLayer := true,
                      deployedSecurityAccess := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { deployedCoreServices := true,
    deployedSupportLayer := true,
    deployedSecurityAccess := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
