import ContractForge
open ContractForge

-- 3.3.2.12/S6: Requirement A trust model and trust system MUST be defined from a legal point of view for every process which includes the roles and responsibilities of the entities involved.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  processRoles : List String
  processResponsibilities : List String
  deriving DecidableEq, Repr

structure Output where
  trustModelDefined : Bool
  legalRequirementsMet : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.processRoles ≠ [] ∧ i.processResponsibilities ≠ []
  post := fun i o => o.trustModelDefined = true ∧
                     o.legalRequirementsMet = true

example : Spec.pre { processRoles := ["RoleA", "RoleB"], processResponsibilities := ["RespA", "RespB"] } ∧
          Spec.post { processRoles := ["RoleA", "RoleB"], processResponsibilities := ["RespA", "RespB"] }
                    { trustModelDefined := true, legalRequirementsMet := true } := by
  unfold Spec; decide
