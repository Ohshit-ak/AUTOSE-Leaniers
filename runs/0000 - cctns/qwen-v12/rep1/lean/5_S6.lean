import ContractForge
open ContractForge

-- 5/S6: The core services, support layer and security and access control components can be deployed as standard components with necessary configuration changes.
-- compiles: True · rejects_bad_example: None · checked: True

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
