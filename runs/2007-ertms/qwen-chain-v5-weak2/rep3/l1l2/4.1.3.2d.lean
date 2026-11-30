import ContractForge
open ContractForge

-- 4.1.3.2d: Permission received shall be indicated to the driver.

-- L0 spec

structure Input where
  permissionReceived : Bool
  deriving DecidableEq, Repr

structure Output where
  permissionReceived : Bool
  indicatingToDriver : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.permissionReceived
  post := fun i o => o.permissionReceived = i.permissionReceived ∧
                     o.indicatingToDriver = true

example : Spec.pre { permissionReceived := true } ∧
          Spec.post { permissionReceived := true }
                     { permissionReceived := true, indicatingToDriver := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { permissionReceived := x.permissionReceived,
    indicatingToDriver := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
