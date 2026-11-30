import ContractForge
open ContractForge

-- 5.2.2/S18: The VCD will be dependent on a number of services that rely on manual and semi-automated input.

-- L0 spec

structure Input where
  services : List String
  deriving DecidableEq, Repr

structure Output where
  manualInput : Bool
  semiAutoInput : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.services.length > 0
  post := fun i o => o.manualInput = true ∧ o.semiAutoInput = true

example : Spec.pre { services := ["service1", "service2"] } ∧
          Spec.post { services := ["service1", "service2"] }
                     { manualInput := true, semiAutoInput := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { manualInput := true,
    semiAutoInput := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
