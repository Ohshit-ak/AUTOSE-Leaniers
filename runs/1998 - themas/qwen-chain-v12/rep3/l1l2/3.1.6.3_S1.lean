import ContractForge
open ContractForge

-- 3.1.6.3/S1: This process shall recognize the values for the requested heating or cooling unit and the ON or OFF status that is being requested.

-- L0 spec

structure Input where
  heatingCoolingUnit : String
  status             : String
  deriving DecidableEq, Repr

structure Output where
  signalGenerated    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.heatingCoolingUnit ≠ "" ∧ i.status ∈ ["ON", "OFF"]
  post := fun i o => o.signalGenerated ↔
    (i.status = "ON" → i.heatingCoolingUnit = "heating") ∧
    (i.status = "OFF" → i.heatingCoolingUnit = "cooling")

example : Spec.pre { heatingCoolingUnit := "heating", status := "ON" } ∧
          Spec.post { heatingCoolingUnit := "heating", status := "ON" }
                    { signalGenerated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { signalGenerated := decide ((x.status = "ON" → x.heatingCoolingUnit = "heating") ∧
    (x.status = "OFF" → x.heatingCoolingUnit = "cooling")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
