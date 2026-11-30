import ContractForge
open ContractForge

-- 4.3.1/S2: EPICS consists of a set of hardware and software components from which a control system can be created.

-- L0 spec

structure Input where
  components : List String
  deriving DecidableEq, Repr

structure Output where
  systemCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.components.Nodup
  post := fun i o => o.systemCreated = true ↔ i.components.length > 0

example : Spec.pre { components := ["component1", "component2"] } ∧
          Spec.post { components := ["component1", "component2"] }
                    { systemCreated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { systemCreated := decide (x.components.length > 0) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
