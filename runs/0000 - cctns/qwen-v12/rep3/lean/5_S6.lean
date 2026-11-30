import ContractForge
open ContractForge

-- 5/S6: The core services, support layer and security and access control components can be deployed as standard components with necessary configuration changes.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  coreServices : List String
  supportLayer : List String
  securityCtrl : List String
  configChanges : List String
  deriving DecidableEq, Repr

structure Output where
  deployedServices : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coreServices.Nodup ∧ i.supportLayer.Nodup ∧ i.securityCtrl.Nodup ∧ i.configChanges.Nodup
  post := fun i o => o.deployedServices = i.coreServices ++ i.supportLayer ++ i.securityCtrl ∧
                     (∀ c ∈ i.configChanges, o.deployedServices.contains c)

example : Spec.pre { coreServices := ["cs1", "cs2"], supportLayer := ["sl1", "sl2"], securityCtrl := ["sc1", "sc2"], configChanges := ["cc1", "cc2"] } ∧
          Spec.post { coreServices := ["cs1", "cs2"], supportLayer := ["sl1", "sl2"], securityCtrl := ["sc1", "sc2"], configChanges := ["cc1", "cc2"] }
                    { deployedServices := ["cs1", "cs2", "sl1", "sl2", "sc1", "sc2", "cc1", "cc2"] } := by
  unfold Spec; decide
