import ContractForge
open ContractForge

-- 5/S6: The core services, support layer and security and access control components can be deployed as standard components with necessary configuration changes.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { deployed := decide (x.coreServices = true ∧ x.supportLayer = true ∧ x.securityAccess = true),
    configChanges := x.configChanges + 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
