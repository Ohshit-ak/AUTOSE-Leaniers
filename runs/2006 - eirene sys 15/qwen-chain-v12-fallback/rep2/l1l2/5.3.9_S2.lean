import ContractForge
open ContractForge

-- 5.3.9/S2: Each of the other cabs on the train will be contacted using its functional number (registered by the other drivers prior to the establishment of the call).

-- L0 spec

structure DriverCall where
  functionalNumber : String
  deriving DecidableEq, Repr

structure Input where
  calls : List DriverCall
  deriving DecidableEq, Repr

structure Output where
  results : List DriverCall
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.Nodup
  post := fun i o => o.results = i.calls

example : Spec.pre { calls := [{ functionalNumber := "A1" }, { functionalNumber := "A2" }] } ∧
          Spec.post { calls := [{ functionalNumber := "A1" }, { functionalNumber := "A2" }] }
                    { results := [{ functionalNumber := "A1" }, { functionalNumber := "A2" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { results := x.calls }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
