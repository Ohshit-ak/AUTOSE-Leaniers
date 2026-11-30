import ContractForge
open ContractForge

-- 5/S7: The customization layer can override and add to the core services based on the specific state requirements and can be plugged with the core services.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  coreServices : List String
  customizations : List String
  stateRequirements : List String
  deriving DecidableEq, Repr

structure Output where
  services : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coreServices.Nodup ∧ i.customizations.Nodup ∧ i.stateRequirements.Nodup
  post := fun i o => o.services = i.coreServices ++ i.customizations.filter (fun c => 
    ∃ s ∈ i.stateRequirements, s = c)

example : Spec.pre { coreServices := ["service1", "service2"], customizations := ["service3", "service4"], stateRequirements := ["service1", "service3"] } ∧
          Spec.post { coreServices := ["service1", "service2"], customizations := ["service3", "service4"], stateRequirements := ["service1", "service3"] }
                    { services := ["service1", "service2", "service3"] } := by
  unfold Spec; decide
