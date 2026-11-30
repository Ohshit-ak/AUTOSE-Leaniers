import ContractForge
open ContractForge

-- 5.4.2/S1: Upon switch on, the Cab radio shall be registered with a mobile network (see section 10.5).

-- L0 spec

structure Input where
  mobileNetworkRegistered : Bool
  deriving DecidableEq, Repr

structure Output where
  mobileNetworkRegistered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNetworkRegistered = false
  post := fun i o => o.mobileNetworkRegistered = true

example : Spec.pre { mobileNetworkRegistered := false } ∧
          Spec.post { mobileNetworkRegistered := false }
                    { mobileNetworkRegistered := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { mobileNetworkRegistered := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
