import ContractForge
open ContractForge

-- 5/S6: The core services, support layer and security and access control components can be deployed as standard components with necessary configuration changes.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  coreServices   : Bool
  supportLayer   : Bool
  securityAccess : Bool
  configChanges  : Nat
  deriving DecidableEq, Repr

structure Output where
  deployed      : Bool
  configChanges : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coreServices = true ∧ i.supportLayer = true ∧ i.securityAccess = true
  post := fun i o => (o.deployed = true ↔ i.coreServices = true ∧ i.supportLayer = true ∧ i.securityAccess = true) ∧
                     (o.configChanges = i.configChanges + 1)

example : Spec.pre { coreServices := true, supportLayer := true, securityAccess := true, configChanges := 5 } ∧
          Spec.post { coreServices := true, supportLayer := true, securityAccess := true, configChanges := 5 }
                     { deployed := true, configChanges := 6 } := by
  unfold Spec; decide
