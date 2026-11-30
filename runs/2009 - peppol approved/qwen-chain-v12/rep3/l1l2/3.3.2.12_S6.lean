import ContractForge
open ContractForge

-- 3.3.2.12/S6: Requirement A trust model and trust system MUST be defined from a legal point of view for every process which includes the roles and responsibilities of the entities involved.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { trustModelDefined := true,
    legalRequirementsMet := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
