import ContractForge
open ContractForge

-- 3.3.2.12/S6: Requirement A trust model and trust system MUST be defined from a legal point of view for every process which includes the roles and responsibilities of the entities involved.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  rolesResponsibilities : List String
  deriving DecidableEq, Repr

structure Output where
  trustModel : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.rolesResponsibilities.Nodup
  post := fun i o => o.trustModel ≠ "" ∧
                     o.trustModel = "A trust model and trust system has been defined from a legal point of view for the process involving the roles and responsibilities of the entities involved." ∧
                     o.trustModel = "A trust model and trust system has been defined from a legal point of view for the process involving the roles and responsibilities of the entities involved." ↔
                     i.rolesResponsibilities.Nodup

example : Spec.pre { rolesResponsibilities := ["Entity A is responsible for data collection", "Entity B is responsible for data processing"] } ∧
          Spec.post { rolesResponsibilities := ["Entity A is responsible for data collection", "Entity B is responsible for data processing"] }
                    { trustModel := "A trust model and trust system has been defined from a legal point of view for the process involving the roles and responsibilities of the entities involved." } := by
  set_option maxRecDepth 1000 in -- Increase recursion depth limit
  unfold Spec; decide
